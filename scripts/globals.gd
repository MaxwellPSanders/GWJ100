extends Node

@onready var default_cursor : Resource = load("res://assets/32_shadow/cursor_default.png")
var earth : Earth
var minerals_count : int = 0

var mineral_scenes : Array[PackedScene] = [
	preload("res://bodies/asteroid/mineral.tscn"),
	preload("res://bodies/asteroid/mineral2.tscn"),
]

var weapon_scenes : Array[PackedScene] = [
	preload("res://bodies/earth/weapons/missile_launcher.tscn"),
	preload("res://bodies/earth/weapons/weapon2.tscn")
]

var mouse_target_zone : Area2D
var mouse_in_firing_area : bool = false

func _ready():
	pass
	#Input.set_custom_mouse_cursor()

func collect_minerals(value : int):
	minerals_count += value
	print("minerals: ", minerals_count)
	#play collection sfx here

func connect_mouse_target_zone():
	mouse_target_zone.mouse_entered.connect(_mouse_enterted)
	mouse_target_zone.mouse_exited.connect(_mouse_exited)

func _mouse_enterted():
	mouse_in_firing_area = true
	if earth.satellites[0] != null:
		Input.set_custom_mouse_cursor(earth.satellites[0].weapons[earth.active_weapon].cursor_image,0, Vector2.ONE*13)

func _mouse_exited():
	mouse_in_firing_area = false
	Input.set_custom_mouse_cursor(default_cursor,0, Vector2.ONE*2)
