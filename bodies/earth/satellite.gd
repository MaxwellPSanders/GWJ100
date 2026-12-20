class_name Satellite extends Node2D

@onready var sprite = $Sprite2D
@onready var detection_area : Area2D = $Area2D

@export var detection_dir : Vector2
@export var sights : Line2D

var weapons : Array[Weapon]

var has_mouse : bool = false

func _ready():
	detection_area.rotate(detection_dir.angle())

func is_mouse_in_area() -> bool:
	var space_state = get_world_2d().direct_space_state
	var params = PhysicsPointQueryParameters2D.new()
	params.position = get_global_mouse_position()
	params.collide_with_areas = true
	
	var results = space_state.intersect_point(params)
	for hit in results:
		if hit.collider == detection_area:
			return true
	return false
	
func _physics_process(delta):
	sprite.rotation = -(self.global_position-self.get_parent().global_position).angle()
	if Globals.laser_on:
		sights.set_point_position(1, Vector2(0,0))
	has_mouse = is_mouse_in_area()

func handle_pointer(dir : Vector2, primary : bool):
	if !Globals.laser_on:
		sights.modulate = Color.TRANSPARENT
	elif primary:
		sights.width = 100
		sights.modulate = Color.RED
	else:
		sights.width = 30
		sights.modulate = Color.WHITE
	sights.set_point_position(1, to_local(dir*100000)*0.1)

func fire(weapon_index : int, dir : Vector2):
	if weapons.size() > weapon_index:
		weapons[weapon_index].fire(dir)
