extends Node3D

@export var move_time : float

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	$Path3D/PathFollow3D.progress_ratio += delta/move_time
