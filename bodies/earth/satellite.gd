class_name Satellite extends Node2D

@onready var sprite = $Sprite2D
@onready var detection_area : Area2D = $Area2D

@export var detection_dir : Vector2
@export var sights : Line2D

var projectile : PackedScene = preload("res://bodies/earth/weapons/projectile.tscn")
var has_mouse : bool = false

func _ready():
	detection_area.rotate(detection_dir.angle())
	detection_area.mouse_entered.connect(_on_mouse_enter)
	detection_area.mouse_exited.connect(_on_mouse_exit)

func _on_mouse_enter():
	has_mouse = true

func _on_mouse_exit():
	has_mouse = false
	
func _physics_process(delta):
	sprite.rotation = -(self.global_position-self.get_parent().global_position).angle()
	sights.set_point_position(1, Vector2(0,0))

func handle_pointer(dir : Vector2, primary : bool):
	if primary:
		sights.width = 10
	else:
		sights.width = 3
	sights.set_point_position(1, to_local(dir*100000)*0.035)

func fire(dir : Vector2):
	#print("a")
	var p = projectile.instantiate() as Projectile
	p.global_position = self.global_position
	self.get_parent().get_parent().add_sibling(p)
	p.fire(dir)
