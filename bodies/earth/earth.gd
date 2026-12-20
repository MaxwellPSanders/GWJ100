class_name Earth
extends Area2D

@onready var satellite_holder = $SatelliteOrbiter
var satellite_scene : PackedScene = preload("res://bodies/earth/satellite.tscn")

@export var num_satellites : int = 5
@export var sat_dist_from_earth : float = 75.0

var satellites : Array[Satellite]
var valid_satellites: Array[Satellite]

var active_weapon : int = 0

signal weapon_changed
signal weapon_added
@onready var audio_stream_player = $AudioStreamPlayer

func _ready():
	Globals.earth = self

	init_satellites()

	if Globals.weapon_scenes.size() > 0:
		active_weapon = 0
	else:
		print("NO WEAPONS ON EARTH " + self.name)
		
	self.area_entered.connect(_on_body_entered)
	
	Globals.generate_level.emit()

func _on_body_entered(body: Area2D) -> void:
	print(body, " entered")
	if body is Asteroid:
		if !body.destroyed:
			body.destroy()
			Globals.damage()

func init_satellites():
	num_satellites = clampi(Globals.num_satellites,1,50)
	for sat in satellites:
		sat.queue_free()
		for weapon in sat.weapons:
			weapon.queue_free()
		sat.weapons = []
	satellites = []
	for i in range(num_satellites):
		var sat : Satellite = satellite_scene.instantiate()
		var angle = 2*PI/num_satellites*i
		sat.position = Vector2.RIGHT.rotated(angle)*sat_dist_from_earth
		sat.detection_dir = Vector2.RIGHT.rotated(angle)
		satellites.append(sat)
		var count : int = 0
		for weapon in Globals.weapon_scenes:
			var w = weapon.instantiate() as Weapon
			if count >= Globals.blue_purchased:
				w.unlocked = false
			else:
				w.unlocked = true
			sat.weapons.append(w)
			sat.add_child(w)
			count += 1
		satellite_holder.add_child(sat)

func _process(delta):
	if $AsteroidSpawner.get_child_count() == 0 and Globals.level_began and $AsteroidSpawner.asteroids_left == 0:
		Globals.level_began = false
		Globals.go_to_shop()
	
	#none of this needs to be active during shop phase
	if !Globals.in_shop:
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

		#if Input.is_action_just_pressed("ui_accept"):
		#	num_satellites += 1
		#	init_satellites()

		if Globals.mouse_in_firing_area and valid_satellites.size() > 0 and (Input.is_action_pressed("shoot") or Input.is_action_pressed("shoot_all")):
			if Input.is_action_pressed("shoot"):
				var sat = valid_satellites.reduce(func(best, current):
					return current if (current.global_position-mouse_pos).length() < (best.global_position-mouse_pos).length() else best
				)
				sat.fire(active_weapon, (mouse_pos-sat.global_position).normalized())
			else:
				for sat in valid_satellites:
					sat.fire(active_weapon, (mouse_pos-sat.global_position).normalized())

		if Input.is_action_just_pressed("switch_weapon_up"):
			active_weapon = clampi(active_weapon-1, 0, Globals.blue_purchased-1)
			emit_signal("weapon_changed",active_weapon)
		elif Input.is_action_just_pressed("switch_weapon_down"):
			active_weapon = clampi(active_weapon+1, 0, Globals.blue_purchased-1)
			emit_signal("weapon_changed",active_weapon)
