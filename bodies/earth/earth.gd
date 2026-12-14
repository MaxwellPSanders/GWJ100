extends StaticBody2D

@onready var satellite_holder = $SatelliteOrbiter

var satellites : Array[Satellite]
var valid_satellites: Array[Satellite]

func _ready():
	for child in satellite_holder.get_children():
		if child is Satellite:
			satellites.append(child)

func _process(delta):
	var mouse_pos = get_global_mouse_position()
	valid_satellites = []
	var best_sat = null
	var shortest = INF
	for sat in satellites:
		if sat.has_mouse:
			if get_global_mouse_position().distance_to(sat.global_position) < shortest:
				shortest = get_global_mouse_position().distance_to(sat.global_position)
				best_sat = sat
			valid_satellites.append(sat)
	for sat in valid_satellites:
		sat.handle_pointer((mouse_pos-sat.global_position).normalized(),sat == best_sat)

		
	if (Input.is_action_just_pressed("shoot") or Input.is_action_just_pressed("shoot_all")) and valid_satellites.size() > 0:
		if Input.is_action_just_pressed("shoot"):
			print("left click :)")
			var sat = valid_satellites.reduce(func(best, current):
				return current if (current.global_position-mouse_pos).length() < (best.global_position-mouse_pos).length() else best
			)
			sat.fire((mouse_pos-sat.global_position).normalized())
		else:
			print("right click :)")
			for sat in valid_satellites:
				sat.fire((mouse_pos-sat.global_position).normalized())
		#var dir : Vector2 = (satellite.global_position-self.global_position).normalized()
		#satellite.fire(dir)
