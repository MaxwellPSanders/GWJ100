extends Node

@onready var default_cursor : Resource = load("res://assets/32_shadow/cursor_default.png")
var earth : Earth
var shop_ui : Shop

var mineral_scenes : Array[PackedScene] = [
	preload("res://bodies/asteroid/mineral.tscn"),
	preload("res://bodies/asteroid/mineral2.tscn"),
]

var weapon_scenes : Array[PackedScene] = [
	preload("res://bodies/earth/weapons/weapon.tscn"),
	preload("res://bodies/earth/weapons/weapon2.tscn"),
	preload("res://bodies/earth/weapons/weapon3.tscn")
]

var mouse_target_zone : Area2D
var mouse_in_firing_area : bool = false
var in_shop : bool = false
var minerals_display : MineralsDisplay
var shields_display : ShieldsDisplay
var weapon_select : WeaponSelect
var music : AudioStreamPlayer
var laser_on : bool = true

var shields : int = 3

var shields_bought : int = 0
var num_satellites : int = 3
var red_purchased : int = 0
var green_purchased : int = 0
var blue_purchased : int = 1
var minerals_count : int = 0

var current_level : int = 1
var level_began : bool = false
signal generate_level

func reset_game():
	#anything that needs to be restored to a default value should be restored here.
	minerals_count = 0
	shields = 3
	num_satellites = 3
	shields_bought = 0
	red_purchased = 0
	green_purchased = 0
	blue_purchased = 3
	current_level = 1

func go_to_shop():
	current_level += 1
	if shop_ui != null:
		print("entering store phase")
		#we should clear all active asteroids (projectiles will clear themselves during shop time)
		in_shop = true
		reset_cursor()
		shop_ui.to_news()

func _physics_process(delta):
	#mocking up the game sequencing using numbers to advance
	pass
func _ready():
	pass
	#Input.set_custom_mouse_cursor()

func collect_minerals(value : int):
	minerals_count += value
	#cap minerals
	minerals_count = clampi(minerals_count, 0, 99999)
	print("minerals: ", minerals_count)
	minerals_display.update(minerals_count)
	#play collection sfx here
	earth.audio_stream_player.pitch_scale = 2.0
	earth.audio_stream_player.play()

func connect_mouse_target_zone():
	mouse_target_zone.mouse_entered.connect(_mouse_enterted)
	mouse_target_zone.mouse_exited.connect(_mouse_exited)

func _mouse_enterted():
	if !in_shop:
		mouse_in_firing_area = true
		if earth.satellites[0] != null:
			Input.set_custom_mouse_cursor(earth.satellites[0].weapons[earth.active_weapon].cursor_image,0, Vector2.ONE*13)

func _mouse_exited():
	if !in_shop:
		mouse_in_firing_area = false
		reset_cursor()

func reset_cursor():
	Input.set_custom_mouse_cursor(default_cursor,0, Vector2.ONE*2)


func damage():
	if shields > 0:
		shields -= 1
		shields_display.set_shields()
	else:
		game_over()

func game_over():
	print("EARTH WAS DESTROYED")
	SceneTransition.change_scene("res://UI/scenes/game_over.tscn")
