extends StaticBody3D

@export var targets : Array[Node]

func interact(_interactor):
	for t in targets:
		t.toggle()
	
