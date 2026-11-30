extends AnimatableBody3D
class_name Door

enum State { CLOSED, OPEN }
@export var initial_state : State = State.CLOSED
@export var open_offset := Vector3(0, 2.1, 0)  # how far it slides when open (local space)
@export var slide_time := 0.4

@onready var closed_pos := position  # place the door in the editor in its CLOSED position
var _tween : Tween

var is_open := false:
	set(value):
		is_open = value
		if is_node_ready():
			_apply(true)

func _ready() -> void:
	is_open = (initial_state == State.OPEN)
	_apply(false)  # snap into place at startup, no animation

func activate() -> void:
	is_open = true

func deactivate() -> void:
	is_open = false

func toggle() -> void:
	is_open = !is_open

func _apply(animate: bool) -> void:
	var target := closed_pos + (open_offset if is_open else Vector3.ZERO)
	if _tween:
		_tween.kill()
	if animate:
		_tween = create_tween()
		_tween.tween_property(self, "position", target, slide_time)
	else:
		position = target
