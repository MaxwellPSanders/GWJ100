extends StaticBody2D

@onready var satellite : Satellite = $SatelliteOrbiter/Satellite

func _process(delta):
	if Input.is_action_just_pressed("shoot"):
		var dir : Vector2 = (satellite.global_position-self.global_position).normalized()
		satellite.fire(dir)
