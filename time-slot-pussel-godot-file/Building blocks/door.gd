@tool
extends AnimatableBody3D
class_name Door

enum State { CLOSED, OPEN }

@export var initial_state : State = State.CLOSED
@export var mode : SourceLogic.Mode = SourceLogic.Mode.ANY:
	set(value):
		mode = value
		notify_property_list_changed()  # uppdaterar inspektorn direkt
@export var required_count := 2         # visas bara när mode == COUNT
@export var open_offset := Vector3(0, 2.1, 0)  # hur långt dörren glider när den är öppen (lokalt)
@export var slide_time := 0.4

@onready var closed_pos := position  # placera dörren i editorn i STÄNGT läge
var _tween : Tween
var _animate_next := false
var _logic := SourceLogic.new()      # egen instans per dörr

var is_open := false:   # saved
	set(value):
		is_open = value
		if is_node_ready() and not Engine.is_editor_hint():
			_apply(_animate_next)

func _validate_property(property: Dictionary) -> void:
	if property.name == "required_count" and mode != SourceLogic.Mode.COUNT:
		property.usage = PROPERTY_USAGE_NO_EDITOR  # dold, värdet sparas ändå

func _ready() -> void:
	if Engine.is_editor_hint():
		return
	is_open = (initial_state == State.OPEN)
	_apply(false)  # snap vid start

# --- Kontraktet mot källor (knappar, spakar, ...) ---

func register_source(source: Object) -> void:
	_logic.register(source)

func set_source(source: Object, active: bool, animate := true) -> void:
	_logic.set_source(source, active)
	var powered := _logic.is_powered(mode, required_count)
	# powered vänder dörrens grundtillstånd (initial_state)
	_set_open((initial_state == State.OPEN) != powered, animate)

# --- Rörelse ---

func _set_open(value: bool, animate: bool) -> void:
	if value == is_open:
		return
	_animate_next = animate
	is_open = value
	_animate_next = false

func _apply(animate := true) -> void:
	var target := closed_pos + (open_offset if is_open else Vector3.ZERO)
	if _tween:
		_tween.kill()
	if animate:
		_tween = create_tween()
		_tween.tween_property(self, "position", target, slide_time)
	else:
		position = target
