extends Node
class_name time_save_component

# variable for the target node that has the properties that are stored
@export var target : Node
# array storing all of the variables that should be saved with a time save as strings
# for a property on the target just write the property name example visible
# for a subproperty of the target write a colon befor the property example :position:x
# for a property of a child of the target write the childs name then a colon then the propert example Dörr_2:visible
@export var properties : Array[String] = []

#stores the saved slots
var slots := {}

func _ready() -> void:
	Signal_bus.save_requested.connect(save_slot)
	Signal_bus.load_requested.connect(load_slot)

func save_slot(slot : int):
	slots[slot] = save_state()

func load_slot(slot : int):
	if slots.has(slot):
		load_state(slots[slot])

func save_state() -> Dictionary:
	var state := {}
	for p in properties:
		var v = _get_value(p)
		state[p] = v.duplicate(true) if (v is Array or v is Dictionary) else v
	return state

func load_state(state: Dictionary) -> void:
	var body := target as RigidBody3D
	for p in state:
		var v = state[p]
		v = v.duplicate(true) if (v is Array or v is Dictionary) else v
		if body and _load_physics_property(body, p, v):
			continue
		_set_value(p, v)
		
# Returns true if the property was handled through the physics server
func _load_physics_property(body: RigidBody3D, p: String, v) -> bool:
	var rid := body.get_rid()
	match p:
		"global_transform":
			PhysicsServer3D.body_set_state(rid, PhysicsServer3D.BODY_STATE_TRANSFORM, v)
		#"global_position":
		#	PhysicsServer3D.body_set_state(rid, PhysicsServer3D.BODY_STATE_TRANSFORM,
		#			Transform3D(body.global_transform.basis, v))
		"linear_velocity":
			PhysicsServer3D.body_set_state(rid, PhysicsServer3D.BODY_STATE_LINEAR_VELOCITY, v)
		"angular_velocity":
			PhysicsServer3D.body_set_state(rid, PhysicsServer3D.BODY_STATE_ANGULAR_VELOCITY, v)
		_:
			return false
	return true

# below are helper functions for converting names to names usable in code and getting variables and values from the names
# i only kinda get how a lot of this works and dont at all for other parts but it works

# Returns [node, property_path] for a string like "health", ":velocity:x" or "Sprite2D:modulate"
func _resolve(p: String) -> Array:
	var path := NodePath(p)
	var names := path.get_concatenated_names()
	var subs := path.get_concatenated_subnames()
	if subs.is_empty():
		# no colon: plain property on the target, e.g. "position", "health"
		return [target, NodePath(p)]
	# has a colon: "Sprite2D:modulate" (child) or ":velocity:x" (target)
	var node: Node = target if names.is_empty() else target.get_node(NodePath(names))
	return [node, NodePath(subs)]

func _get_value(p: String):
	var r := _resolve(p)
	if r[0] == null:
		push_error("TimeSave: no node for '%s' (target = %s)" % [p, target])
		return null
	var v = r[0].get_indexed(r[1])
	if v == null:
		push_warning("TimeSave: '%s' not found on %s" % [p, r[0].name])
	return v

func _set_value(p: String, value) -> void:
	var r := _resolve(p)
	if r[0] == null:
		return
	r[0].set_indexed(r[1], value)
