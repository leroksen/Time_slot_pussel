@tool
extends Path3D

@export var move_time : float = 1.0
@export var moving_by_default := false   # true = moves by default, stops when powered
@export var mode : SourceLogic.Mode = SourceLogic.Mode.ANY:
	set(value):
		mode = value
		notify_property_list_changed()
@export var required_count := 2          # only shown when mode == COUNT

var _logic := SourceLogic.new()
var is_moving := false

func _validate_property(property: Dictionary) -> void:
	if property.name == "required_count" and mode != SourceLogic.Mode.COUNT:
		property.usage = PROPERTY_USAGE_NO_EDITOR

func _ready() -> void:
	if Engine.is_editor_hint():
		return
	is_moving = moving_by_default   # state before any source has reported

func register_source(source: Object) -> void:
	_logic.register(source)

func set_source(source: Object, active: bool, _animate := true) -> void:
	_logic.set_source(source, active)
	var powered := _logic.is_powered(mode, required_count)
	# powered flips the default state
	is_moving = moving_by_default != powered

func _physics_process(delta: float) -> void:
	if Engine.is_editor_hint():
		return
	if is_moving:
		$PathFollow3D.progress_ratio += delta / move_time
