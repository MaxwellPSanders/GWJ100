extends Node2D

var asteroid = preload("res://bodies/asteroid/asteroid.tscn")
@export var spawn_distance = 505

func _ready():
	var new_sat = asteroid.instantiate()
	var rand_angle = randf() * TAU
	var offset = Vector2.from_angle(rand_angle) * 505
	new_sat.global_position = offset
	add_child(new_sat)
	print("Spawn????",offset)
