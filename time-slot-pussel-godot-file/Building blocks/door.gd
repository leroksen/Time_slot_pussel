extends AnimatableBody3D
class_name Door

enum State { CLOSED, OPEN }
@export var initial_state : State = State.CLOSED
@export var open_offset := Vector3(0, 2.1, 0)  # how far it slides when open (local space)
@export var slide_time := 0.4

@onready var closed_pos := position  # place the door in the editor in its CLOSED position
var _tween : Tween

var slot_activated = true

var is_open := false:
	set(value):
		is_open = value
		if is_node_ready():
			if slot_activated:
				_apply(false)
			else:
				_apply(true)
				slot_activated = true

func _ready() -> void:
	is_open = (initial_state == State.OPEN)
	_apply(false)  # snap into place at startup, no animation

func activate() -> void:
	slot_activated = false
	is_open = true

func deactivate() -> void:
	slot_activated = false
	is_open = false

func toggle() -> void:
	slot_activated = false
	is_open = !is_open

func set_powered(powered: bool, animate := true) -> void:
	slot_activated = not animate   # your flag: false means "animate next change"
	is_open = (initial_state == State.OPEN) != powered

func _apply(animate := true) -> void:
	var target := closed_pos + (open_offset if is_open else Vector3.ZERO)
	if _tween:
		_tween.kill()
	if animate:
		_tween = create_tween()
		_tween.tween_property(self, "position", target, slide_time)
	else:
		position = target
