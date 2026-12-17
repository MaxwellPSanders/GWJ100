class_name Mineral
extends Area2D

@export var value : int = 1
var collected : bool = false
var scattered : bool = false
@export var color : Color
@export var min_speed : float
@export var max_speed : float
var dir : Vector2
var speed : float

func _ready() -> void:
	self.modulate = color
	self.mouse_entered.connect(_collect)

func _physics_process(delta: float) -> void:
	if scattered:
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
	dir = Vector2.DOWN.rotated(randf_range(0,2*PI))
