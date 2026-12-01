extends Path3D

@export var move_time : float = 1.0

func _physics_process(delta: float) -> void:
	$PathFollow3D.progress_ratio += delta/move_time
