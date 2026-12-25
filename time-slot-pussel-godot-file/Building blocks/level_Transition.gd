extends Node3D

@export var next_scene: PackedScene

func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		Signal_bus.level_requested.emit(next_scene.resource_path)
