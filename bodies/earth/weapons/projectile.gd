class_name Projectile extends Area2D

@export var speed : float = 50.0
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@export var damage : int = 3
var velocity : Vector2

func fire(dir : Vector2):
	rotation = atan2(dir.y, dir.x)+PI/2
	velocity = dir * speed

func _ready() -> void:
	self.area_entered.connect(_on_hit)

func _on_hit(body: Area2D):
	if body is Asteroid:
		body.hit(damage)
		self.queue_free()

func _physics_process(delta):
	self.global_position += velocity*delta
	#projectiles deleted after travelling a certain distance; value is hardcoded based on distance from Earth to edge of cirle
	if position.length() > 500:
		self.queue_free()
