extends Node2D

var asteroid = preload("res://bodies/asteroid/asteroid.tscn")
@export var spawn_distance = 505

func _ready():
	spawn_asteroid(true)
	spawn_asteroid(false)
	spawn_asteroid(true)

func spawn_asteroid(clockwise:bool):
	var new_sat = asteroid.instantiate()
	
	new_sat.current_angle = randf() * TAU
	new_sat.global_position = Vector2.from_angle(new_sat.current_angle) * spawn_distance
	new_sat.clockwise = clockwise
	
	add_child(new_sat)
