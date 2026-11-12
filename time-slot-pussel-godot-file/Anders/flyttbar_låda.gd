extends CharacterBody3D
var is_held := false
@onready var player = $"../Karaktär"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	velocity = Vector3.ZERO
	
	#Hold
	if is_held == true:
		self.reparent(player.find_child('carry_point'))
		if global_position.distance_to(player.find_child('carry_point').global_position) > 0.1 and global_position.distance_to(player.find_child('carry_point').global_position) < 3:
			velocity = ((player.find_child('carry_point').global_position - global_position).normalized()) * 10
		elif global_position.distance_to(player.find_child('carry_point').global_position) >= 3:
			is_held = false
		move_and_slide()

	#Drop
	elif is_held == false:
		self.reparent(player.get_parent())
		if !is_on_floor():
			velocity = Vector3.DOWN
		elif is_on_floor():
			velocity = Vector3.ZERO
		move_and_slide()

func interact() -> void:
	is_held = !is_held
	
