extends CharacterBody3D

#movement constant
const SPEED = 5.0
const JUMP_VELOCITY = 4.5

#easier acces to the raycast and a bool for if a interactable is overlapping with the raycast
@onready var cast := $RayCast3D
@onready var carry_point := $Camera3D/carry_point
var visible_interactable = null


func _ready() -> void:
	#removes the mouse from the screen should be moved to different script when a menus are added
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _physics_process(delta: float) -> void:

	# Add the gravity.
	#if not is_on_floor():
	#	velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("Space") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	var input_dir := Input.get_vector("A", "D", "W", "S")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
	
	move_and_slide()
	
	
	if visible_interactable:
		if Input.is_action_just_pressed("Interact"):
			visible_interactable.interact(self)
	
	#handles if there is an interactable overlapping with the raycast and saves it
	if cast.get_collider():
		var  col : Node3D = cast.get_collider()
		if col.is_in_group("Interactables"):
			Signal_bus.interactable_seen.emit()
			visible_interactable = col
	else: 
		Signal_bus.interactable_unseen.emit() 
		visible_interactable = null

#handles all inputs that nothing else has used yet
func _unhandled_input(event: InputEvent) -> void:
	#checks is if the buttons for the time slots are pressed and if ctrl is pressed and emits the corresponding signal
	for slot in [1, 2, 3]:
		if event.is_action_pressed("Slot_%d" % slot):
			if Input.is_action_pressed("Ctrl"):
				Signal_bus.save_requested.emit(slot)
			else:
				Signal_bus.load_requested.emit(slot)
	
	#handles mouse movement to camera motion
	if event is InputEventMouseMotion:
		$Camera3D.rotation.x += -event.screen_relative.y/600
		rotation.y += -event.screen_relative.x/600
		
		cast.rotation.x += -event.screen_relative.y/600
