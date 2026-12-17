extends Node

var earth : Earth
var minerals_count : int = 0

func collect_minerals(value : int):
	minerals_count += value
	print("minerals: ", minerals_count)
	#play collection sfx here
