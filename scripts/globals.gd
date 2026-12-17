extends Node

var earth : Earth
var minerals_count : int = 0

var mineral_scenes : Array[PackedScene] = [
	preload("res://bodies/asteroid/mineral.tscn"),
	preload("res://bodies/asteroid/mineral2.tscn"),
]

func collect_minerals(value : int):
	minerals_count += value
	print("minerals: ", minerals_count)
	#play collection sfx here
