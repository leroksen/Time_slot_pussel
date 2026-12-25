extends Node

enum State { MAIN_MENU, PLAYING, PAUSED }

@onready var level_container: Node = $LevelContainer
@onready var main_menu: Control = $Ui/MainMenu
@onready var level_select: Control = $Ui/MainMenu/LevelSelect
@onready var hud: Control = $Ui/HUD
@onready var pause_menu: Control = $Ui/PauseMenu

var state := State.MAIN_MENU
var current_level: Node
var current_path := ""


func _ready() -> void:
	# Main and the UI keep running while paused, the level does not
	process_mode = Node.PROCESS_MODE_ALWAYS
	level_container.process_mode = Node.PROCESS_MODE_PAUSABLE

	level_select.level_selected.connect(load_level)
	Signal_bus.level_requested.connect(load_level, CONNECT_DEFERRED)
	Signal_bus.resume_requested.connect(set_state.bind(State.PLAYING))
	Signal_bus.restart_requested.connect(restart_level)
	Signal_bus.main_menu_requested.connect(show_main_menu)

	set_state(State.MAIN_MENU)


# The one place that decides what is visible, paused and captured
func set_state(new_state: State) -> void:
	state = new_state
	main_menu.visible = state == State.MAIN_MENU
	hud.visible = state == State.PLAYING
	pause_menu.visible = state == State.PAUSED
	get_tree().paused = state != State.PLAYING

	if state == State.PLAYING:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	else:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


func _unhandled_input(event: InputEvent) -> void:
	if not event.is_action_pressed("ui_cancel"):
		return
	match state:
		State.PLAYING:
			set_state(State.PAUSED)
		State.PAUSED:
			set_state(State.PLAYING)


func load_level(path: String) -> void:
	unload_level()
	current_path = path
	current_level = load(path).instantiate()
	level_container.add_child(current_level)
	set_state(State.PLAYING)


func unload_level() -> void:
	if current_level:
		level_container.remove_child(current_level)
		current_level.queue_free()
		current_level = null


func restart_level() -> void:
	if current_level:
		load_level(current_path)


func show_main_menu() -> void:
	unload_level()
	main_menu.show_screen(main_menu.home)
	set_state(State.MAIN_MENU)
