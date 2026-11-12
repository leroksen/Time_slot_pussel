extends Node3D

@onready var d_1 = $"Dörr_1"
@onready var d_2 = $"Dörr_2"

#function that flips what door is open
#rudamentary could be better as it only makes them invisible and turns of their collision with the player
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
