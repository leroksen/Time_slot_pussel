extends Node3D

@export var next_scene : PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_3d_body_entered(body: Node3D) -> void:
	var p_pos_rel_tran = position - body.position 
	if not body.is_in_group('player'):
		return
	
	get_tree().root.add_child(next_scene.instantiate())
	body.position = Vector3.ZERO + p_pos_rel_tran
	
	for child in get_tree().root.get_children():
		if child.is_in_group('level'):
			child.queue_free()
		
	
	pass # Replace with function body.
