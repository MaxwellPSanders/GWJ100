class_name Weapon
extends Node2D
# Defines the default weapon
# Spawns projectile on shoot action pressed when weapon is active

@export var PROJECTILE : PackedScene 

func fire(dir : Vector2):
	var p = PROJECTILE.instantiate() as Projectile
	p.global_position = self.global_position
	self.get_parent().get_parent().add_sibling(p)
	p.fire(dir)
