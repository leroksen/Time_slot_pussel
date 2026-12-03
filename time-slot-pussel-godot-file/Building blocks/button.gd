@tool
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
		if is_node_ready() and not Engine.is_editor_hint():
			_move(_animate)

func _get_configuration_warnings() -> PackedStringArray:
	var w := PackedStringArray()
	for t in targets:
		if t and not t.has_method("set_source"):
			w.append("%s saknar set_source()" % t.name)
	return w

func _ready() -> void:
	if Engine.is_editor_hint():
		return
	Signal_bus.load_requested.connect(_on_load_requested)
	for t in targets:
		t.register_source(self)
	_refresh.call_deferred(false)  # deferred så att mottagarna hunnit bli klara

func _on_area_3d_body_entered(_body: Node3D) -> void:
	_refresh(true)

func _on_area_3d_body_exited(_body: Node3D) -> void:
	_refresh(true)

func _on_load_requested(_slot: int) -> void:
	# sparade is_up har just återställts (snap); vänta på att fysiken uppdaterar Area3D
	await get_tree().physics_frame
	await get_tree().physics_frame
	_refresh(true)

func _weight_count() -> int:
	var n := 0
	for body in $Area3D.get_overlapping_bodies():
		if body.is_in_group("Button_weight"):
			n += 1
	return n

func _refresh(animate: bool) -> void:
	var should_be_up := _weight_count() == 0
	if should_be_up != is_up:
		_animate = animate
		is_up = should_be_up
		_animate = false
	# Skicka alltid tillståndet, även om det är oförändrat. Efter en laddning
	# kan mottagarens lista vara inaktuell trots att knappen ser likadan ut.
	_push(animate)

func _push(animate: bool) -> void:
	for t in targets:
		t.set_source(self, not is_up, animate)

func _move(animate: bool) -> void:
	if _tween:
		_tween.kill()
	var target := closed_pos + (Vector3.ZERO if is_up else down_offset)
	if animate:
		_tween = create_tween()
		_tween.tween_property(self, "position", target, slide_time)
	else:
		position = target
