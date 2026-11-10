extends Label

func _ready() -> void:
	#showes the label on the screen when an interactable is interactable
	Signal_bus.interactable_seen.connect(func(): visible = true)
	Signal_bus.interactable_unseen.connect(func(): visible = false)
