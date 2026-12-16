class_name Earth
extends StaticBody2D

@onready var satellite_holder = $SatelliteOrbiter
var satellite_scene : PackedScene = preload("res://bodies/earth/satellite.tscn")

@export var num_satellites : int = 5
@export var sat_dist_from_earth : float = 75.0

var satellites : Array[Satellite]
var valid_satellites: Array[Satellite]

@export var weapon_scenes : Array[PackedScene]
var active_weapon : int = 0

func _ready():
	Globals.earth = self
	num_satellites = clampi(num_satellites,1,50)
	for i in range(num_satellites):
		var sat : Satellite = satellite_scene.instantiate()
		var angle = 2*PI/num_satellites*i
		sat.position = Vector2.RIGHT.rotated(angle)*sat_dist_from_earth
		sat.detection_dir = Vector2.RIGHT.rotated(angle)
		for weapon in weapon_scenes:
			var w = weapon.instantiate() as Weapon
			w.global_position = sat.global_position
			sat.weapons.append(w)
			sat.add_child(w)
		satellite_holder.add_child(sat)
		satellites.append(sat)

	if weapon_scenes.size() > 0:
		active_weapon = 0
	else:
		print("NO WEAPONS ON EARTH " + self.name)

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

	if Input.is_action_just_pressed("switch_weapon_up"):
		print("active weapon before switch up ", active_weapon)
		active_weapon = clampi(active_weapon+1, 0, weapon_scenes.size()-1)
		print("active weapon after switch up ", active_weapon)
	elif Input.is_action_just_pressed("switch_weapon_down"):
		print("active weapon before switch down ", active_weapon)
		active_weapon = clampi(active_weapon-1, 0, weapon_scenes.size()-1)
		print("active weapon after switch down ", active_weapon)
		
	if (Input.is_action_pressed("shoot") or Input.is_action_pressed("shoot_all")) and valid_satellites.size() > 0:
		if Input.is_action_pressed("shoot"):
			var sat = valid_satellites.reduce(func(best, current):
				return current if (current.global_position-mouse_pos).length() < (best.global_position-mouse_pos).length() else best
			)
			sat.fire(active_weapon, (mouse_pos-sat.global_position).normalized())
		else:
			for sat in valid_satellites:
				sat.fire(active_weapon, (mouse_pos-sat.global_position).normalized())
