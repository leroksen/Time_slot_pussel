class_name SourceLogic
extends RefCounted
## Håller reda på vilka källor som är på och räknar ut om en mottagare ska vara aktiv.
## Är inte en nod, så den syns aldrig i scenträdet.

enum Mode {
	ANY,     # aktiv om minst en källa är på (OR)
	ALL,     # aktiv om alla registrerade källor är på (AND)
	COUNT,   # aktiv om minst `required_count` källor är på
	PARITY,  # aktiv om ett udda antal källor är på
}

var _registered := {}   # alla källor som någonsin pekat på mottagaren
var _active := {}       # källor som just nu är på

func register(source: Object) -> void:
	_registered[source] = true

func set_source(source: Object, active: bool) -> void:
	_registered[source] = true
	if active:
		_active[source] = true
	else:
		_active.erase(source)

func is_powered(mode: Mode, required_count := 2) -> bool:
	_purge()
	var n := _active.size()
	match mode:
		Mode.ANY:    return n > 0
		Mode.ALL:    return _registered.size() > 0 and n >= _registered.size()
		Mode.COUNT:  return n >= required_count
		Mode.PARITY: return n % 2 == 1
	return false

# Tar bort källor som har raderats (t.ex. vid scenbyte)
func _purge() -> void:
	for d in [_registered, _active]:
		for k in d.keys():
			if not is_instance_valid(k):
				d.erase(k)
