extends Node3D
class_name liftable_component

@export var target : Node

#Alla holders behöver en "carry_point" kopplad till kameran, om inga kamera, synd. Lös det.
#har ändrat så att alla holders behöver en variabel som heter carry_point som är definerade på de
#Fann, det är ju smartare än min idé.
var holder
var is_held := false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	
	#Hold
	if is_held == true:
		#Utifrån den som håller lådan, hitta dens bär_punkt för att hitta rörelse vektorn 
		
		var lifting_point = holder.carry_point.global_position
		var object_center = self.global_position
		var carrying_vector = lifting_point - object_center
		
		#Om bärpunkten är förlångt bort ska objekten tappas. Vi skapar ny mätning så den mäter till spelaren, inte kameran.
		var distance_to_holder = holder.global_position - object_center
		if distance_to_holder.length() > 3:
			is_held = false
		
		#Utöva en kraft på objektet i bärpunktens riktning
		target.apply_central_force(carrying_vector*30)
		
		

	#Drop
	elif is_held == false:
		#Godot löser allt :D
		holder = null

func get_lifted(probably_player) -> void:
	#Tappar eller lyfter lådan
	is_held = !is_held
	if is_held:
		holder = probably_player
	
