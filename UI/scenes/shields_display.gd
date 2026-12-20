class_name ShieldsDisplay 
extends Control

@onready var shields : Array[TextureRect] = [
	$ShieldPip3/ShieldPipTex,
	$ShieldPip2/ShieldPipTex,
	$ShieldPip1/ShieldPipTex
]

var full_shield : Resource = load("res://UI/images/shield_pip_full.png")
var empty_shield : Resource = load("res://UI/images/shield_pip_empty.png")

# Called when the node enters the scene tree for the first time.
func _ready():
	Globals.shields_display = self
	for shield in shields:
		shield.texture = full_shield

func set_shields():
	var count : int = 0
	for shield in shields:
		if Globals.shields > count:
			shield.texture = full_shield
		else:
			shield.texture = empty_shield
		count += 1
