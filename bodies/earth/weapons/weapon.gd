class_name Weapon
extends Node2D
# Defines the default weapon
# Spawns projectile on shoot action pressed when weapon is active

@export var PROJECTILE : PackedScene 

func _ready():
	var p = PROJECTILE.instantiate()
	self.add_child(p)
