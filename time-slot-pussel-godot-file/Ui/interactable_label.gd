extends Label


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Signal_bus.interactable_seen.connect(func(): visible = true)
	Signal_bus.interactable_unseen.connect(func(): visible = false)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
