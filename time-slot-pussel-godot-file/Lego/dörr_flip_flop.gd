extends Node3D

@onready var d_1 = $"Dörr_1"
@onready var d_2 = $"Dörr_2"

#function that flips what door is open
#rudamentary could be better as it only makes them invisible and turns of their collision with the player
func flip():
	d_1.collision_layer = !d_1.collision_layer
	d_1.visible = !d_1.visible
	
	d_2.collision_layer = !d_2.collision_layer
	d_2.visible = !d_2.visible
