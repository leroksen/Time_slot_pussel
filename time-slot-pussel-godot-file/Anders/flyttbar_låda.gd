extends RigidBody3D

@onready var liftable = $liftable_component

# Skriv om all kod så 
# Hållning utförs av en komponent
# Inga direkta definitioner till spelaren, använd interact signal
# Bygg om med rigidbody istället för karaktärbody (kanske)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func load_save():
	
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func interact(holder) -> void:
	self.liftable.get_lifted(holder)
	
