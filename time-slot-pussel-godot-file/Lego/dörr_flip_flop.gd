extends Node3D

@onready var d_1 = $"Dörr_1"
@onready var d_2 = $"Dörr_2"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func flip():
	if d_1.get_collision_layer_value(1):
		d_1.collision_layer = false
		d_1.visible = false
	else:
		d_1.collision_layer = true
		d_1.visible = true
	
	if d_2.get_collision_layer_value(1):
		d_2.collision_layer = false
		d_2.visible = false
	else: 
		d_2.collision_layer = true
		d_2.visible = true
