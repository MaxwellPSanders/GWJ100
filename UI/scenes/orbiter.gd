extends Node2D

@export var orbit_speed : float = 0.1
@export var billboard : bool = true

var orbiters : Array[Node]

func _ready():
	orbiters = self.get_children()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	self.rotate(delta*orbit_speed)
	if billboard:
		for orbiter in orbiters:
			orbiter.rotate(-delta*orbit_speed)
	
