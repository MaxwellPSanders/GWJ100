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
var damage_mod : float = 1.0

func _ready():
	cooldown.timeout.connect(_on_cooldown)
	cooldown.wait_time = cooldown.wait_time * .9 ** Globals.green_purchased
	damage_mod = damage_mod * 1.1 ** Globals.red_purchased

func _on_cooldown():
	can_fire = true

func fire(dir : Vector2):
	if can_fire:
		sfx.play()
		var p = PROJECTILE.instantiate() as Projectile
		p.damage *= damage_mod
		p.global_position = self.global_position
		Globals.earth.add_sibling(p)
		p.fire(dir)
		can_fire = false
		cooldown.start()
