class_name Mineral
extends Area2D

@export var value : int = 1
var collected : bool = false
var scattered : bool = false
@export var color : Color
@export var min_speed : float = 20.0
@export var max_speed : float = 50.0
@export var min_angle : float = -PI/4
@export var max_angle : float = PI/4
var dir : Vector2
var speed : float

func _ready() -> void:
	self.modulate = color
	self.mouse_entered.connect(_collect)

func _physics_process(delta: float) -> void:
	if scattered:
		#print("wahoo!")
		self.global_position += dir * speed * delta

func _collect():
	if !collected:
		collected = true
		Globals.collect_minerals(value)
		self.queue_free()

func scatter():
	visible = true
	scattered = true
	speed = randf_range(min_speed, max_speed)
	dir = (self.global_position - Globals.earth.global_position).normalized().rotated(randf_range(min_angle, max_angle))
