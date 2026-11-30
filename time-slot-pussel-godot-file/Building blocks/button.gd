extends AnimatableBody3D

@export var targets : Array[Node]
@export var slide_time := 0.4
const down_offset : Vector3 = Vector3(0, -0.1, 0)
@onready var closed_pos := position

var _tween : Tween
var _animate := false

var is_up := true:   # saved
	set(value):
		is_up = value
		if is_node_ready():
			_move(_animate)

func _ready() -> void:
	Signal_bus.load_requested.connect(_on_load_requested)
	_refresh(false)

func _on_area_3d_body_entered(_body: Node3D) -> void:
	_refresh(true)

func _on_area_3d_body_exited(_body: Node3D) -> void:
	_refresh(true)

func _on_load_requested(_slot: int) -> void:
	# the saved is_up has just been restored (snapped); wait for physics to update the Area3D
	await get_tree().physics_frame
	await get_tree().physics_frame
	_refresh(true)   # if nothing is on it, it rises with animation

func _weight_count() -> int:
	var n := 0
	for body in $Area3D.get_overlapping_bodies():
		if body.is_in_group("Button_weight"):
			n += 1
	return n

func _refresh(animate: bool) -> void:
	var should_be_up := _weight_count() == 0
	if should_be_up == is_up:
		return
	_animate = animate
	is_up = should_be_up
	_animate = false
	for t in targets:
		t.set_powered(not is_up, animate)

func _move(animate: bool) -> void:
	if _tween:
		_tween.kill()
	var target := closed_pos + (Vector3.ZERO if is_up else down_offset)
	if animate:
		_tween = create_tween()
		_tween.tween_property(self, "position", target, slide_time)
	else:
		position = target
