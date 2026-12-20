class_name Weapon
extends Node2D
# Defines the default weapon
# Spawns projectile on shoot action pressed when weapon is active

@export var PROJECTILE : PackedScene
@onready var cooldown : Timer = $Cooldown
@onready var sfx : AudioStreamPlayer = $AudioStreamPlayer
@export var name_label : String = "Weapon"
var can_fire : bool = true
@export var unlocked : bool = false
@export var cursor_image : Resource = preload("res://assets/32_shadow/Cursor-0.png")
@export var laser_guided : bool = false

func _ready():
	cooldown.timeout.connect(_on_cooldown)

func _on_cooldown():
	can_fire = true

func fire(dir : Vector2):
	if can_fire:
		sfx.play()
		var p = PROJECTILE.instantiate() as Projectile
		p.global_position = self.global_position
		Globals.earth.add_sibling(p)
		p.fire(dir)
		can_fire = false
		cooldown.start()
