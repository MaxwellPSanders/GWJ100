class_name Projectile extends CharacterBody2D

@export var speed : float = 50.0

func fire(dir : Vector2):
	velocity = dir * speed

func _physics_process(delta):
	move_and_slide()
