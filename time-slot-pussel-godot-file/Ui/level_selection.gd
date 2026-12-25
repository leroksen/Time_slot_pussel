extends Control

const LEVEL_DIR := "res://Levels/"

signal level_selected(path: String)

@onready var grid: GridContainer = %LevelGrid


func _ready() -> void:
	print(get_level_files())
	for file in get_level_files():
		var button := Button.new()
		button.text = file.get_basename().lstrip("0123456789_").capitalize()
		button.custom_minimum_size = Vector2(96, 96)
		button.pressed.connect(level_selected.emit.bind(LEVEL_DIR + file))
		grid.add_child(button)

func get_level_files() -> Array[String]:
	var files: Array[String] = []
	for file in ResourceLoader.list_directory(LEVEL_DIR):
		if file.ends_with(".tscn") or file.ends_with(".scn"):
			files.append(file)
	files.sort_custom(func(a: String, b: String) -> bool: return a.naturalnocasecmp_to(b) < 0)
	return files
