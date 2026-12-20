extends Node2D

var asteroid = preload("res://bodies/asteroid/asteroid.tscn")
@export var spawn_distance = 505

var asteroids_left = 0 
var spawn_timer_max = 3
var spawn_timer = spawn_timer_max

func _ready():
	Globals.generate_level.connect(generate_level)
	#for i in range(20):
	#	spawn_asteroid(true,randf_range(0.7,1.4),randi_range(2,5),20, randf_range(0.8,10), 0,randf() * TAU)
	#spawn_asteroid(true,randf_range(0.7,1.4),randi_range(2,5),20, randf_range(0.8,10), randf_range(1,2),randf() * TAU)
	#spawn_asteroid(false,randf_range(0.7,1.4),randi_range(2,5),randf_range(0.5,1), randf_range(0.8,10), randf_range(1,2),randf() * TAU)
	#spawn_asteroid(true,randf_range(0.7,1.4),randi_range(2,5),randf_range(0.5,1), randf_range(0.8,10), randf_range(1,2),randf() * TAU)

func _physics_process(delta):
	if spawn_timer <= 0 and asteroids_left > 0:
		
		spawn_asteroid(randi()%2,#do not change
		randf_range(0.7,1.4),#size
		randi_range(2,2+Globals.current_level*3),#hit points
		randf_range(0.5,0.90),#speed of orbit
		randf_range(0.8,1+Globals.current_level*2), #initial speed of descent
		randf_range(1,1+Globals.current_level*0.1), #gravity acceleration
		randf() * TAU)#do not change
		
		spawn_timer = randf_range(0.5, spawn_timer_max)
		asteroids_left -= 1
	spawn_timer -= delta
		
func generate_level():
	asteroids_left = Globals.current_level*5
	Globals.level_began = true

func spawn_asteroid(clockwise:bool, size:float, hit_points:int, orbital_speed_scale:float, falling_speed_initial_scale:float, falling_speed_mod_scale:float, initial_angle:float):
	var new_sat : Asteroid = asteroid.instantiate()
	
	new_sat.current_angle = initial_angle
	new_sat.scale *= size
	new_sat.hit_points = hit_points
	new_sat.orbital_velocity *= orbital_speed_scale
	new_sat.falling_velocity *= falling_speed_initial_scale
	new_sat.falling_modifier *= falling_speed_mod_scale
	new_sat.global_position = Vector2.from_angle(new_sat.current_angle) * spawn_distance
	new_sat.clockwise = clockwise
	
	add_child(new_sat)
