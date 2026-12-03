extends Path3D

@export var move_time : float = 1.0
@export var mode : SourceLogic.Mode = SourceLogic.Mode.ANY
@export var required_count := 2

var _logic := SourceLogic.new()
var powered := false

func register_source(source: Object) -> void:
	_logic.register(source)

func set_source(source: Object, active: bool, _animate := true) -> void:
	_logic.set_source(source, active)
	powered = _logic.is_powered(mode, required_count)

func _physics_process(delta: float) -> void:
	if powered:
		$PathFollow3D.progress_ratio += delta / move_time
