class_name Weapon
extends Node2D
# Defines the default weapon
# Spawns projectile on shoot action pressed when weapon is active

@export var PROJECTILE : PackedScene
@onready var cooldown : Timer = $Cooldown
var can_fire : bool = true

func _ready():
	cooldown.timeout.connect(_on_cooldown)

func _on_cooldown():
	can_fire = true

func fire(dir : Vector2):
	if can_fire:
		var p = PROJECTILE.instantiate() as Projectile
		p.global_position = self.global_position
		self.get_parent().get_parent().add_sibling(p)
		p.fire(dir)
		can_fire = false
		cooldown.start()
