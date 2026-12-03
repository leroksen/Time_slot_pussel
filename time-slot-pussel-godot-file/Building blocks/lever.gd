@tool
extends StaticBody3D

@export var targets : Array[Node]

var is_on := false   # saved

func _get_configuration_warnings() -> PackedStringArray:
	var w := PackedStringArray()
	for t in targets:
		if t and not t.has_method("set_source"):
			w.append("%s saknar set_source()" % t.name)
	return w

func _ready() -> void:
	if Engine.is_editor_hint():
		return
	Signal_bus.load_requested.connect(_on_load_requested)
	for t in targets:
		t.register_source(self)
	_push.call_deferred(false)

func interact(_interactor) -> void:
	is_on = not is_on
	_push(true)

func _on_load_requested(_slot: int) -> void:
	# vänta så att sparade värden hunnit återställas, synka sedan mottagarna
	await get_tree().physics_frame
	_push(true)

func _push(animate: bool) -> void:
	for t in targets:
		t.set_source(self, is_on, animate)
