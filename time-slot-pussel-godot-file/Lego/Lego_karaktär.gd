extends CharacterBody3D


const SPEED = 5.0
const JUMP_VELOCITY = 4.5

@onready var cast := $RayCast3D

var visible_interactable = null

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _physics_process(delta: float) -> void:

		# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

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
			visible_interactable.interact()
	
	if cast.get_collider():
		var  col : Node3D = cast.get_collider()
		if col.is_in_group("Interactables"):
			Signal_bus.interactable_seen.emit()
			visible_interactable = col
	else: 
		Signal_bus.interactable_unseen.emit() 
		visible_interactable = null

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		$Camera3D.rotation.x += -event.screen_relative.y/600
		rotation.y += -event.screen_relative.x/600
		
		cast.rotation.x += -event.screen_relative.y/600
