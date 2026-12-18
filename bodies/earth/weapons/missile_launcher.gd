class_name MissileLauncher
extends Weapon
# Defines the default weapon
# Spawns projectile on shoot action pressed when weapon is active

#@export var PROJECTILE : PackedScene
#@onready var cooldown : Timer = $Cooldown
#@export var name_label : String = "Weapon"
#var can_fire : bool = true

func fire(dir : Vector2):
	if can_fire:
		var p = PROJECTILE.instantiate() as Projectile
		p.global_position = self.global_position
		Globals.earth.add_sibling(p)
		p.fire(dir)
		can_fire = false
		cooldown.start()
