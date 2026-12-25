extends Control

@onready var home: Control = $Home
@onready var level_select: Control = $LevelSelect

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	show_screen(home)

func _on_start_game_button_button_down() -> void:
	print("start level 1")
	pass # Replace with function body.


func _on_options_button_button_down() -> void:
	print("open options")
	pass # Replace with function body.


func _on_chose_level_button_button_down() -> void:
	show_screen(level_select)


func _on_exit_game_button_button_down() -> void:
	get_tree().quit()
	pass # Replace with function body.


func show_screen(screen: Control):
	for child in get_children():
		child.visible = child == screen

func _unhandled_input(event: InputEvent) -> void:
	if is_visible_in_tree() and event.is_action_pressed("ui_cancel"):
		if  not home.visible:
			show_screen(home)
		else:
			get_tree().quit()
