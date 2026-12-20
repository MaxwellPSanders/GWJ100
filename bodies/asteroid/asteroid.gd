class_name Asteroid
extends Area2D

@export var orbital_velocity = 0.01
@export var falling_velocity = 1
var current_angle : float = 0

var orbital_modifier = 1
@export var falling_modifier = 1

var clockwise = false

#this could be moved to globals, and all asteroids could pull from mineral banks
@export var mineral_scenes : Array[PackedScene]
var minerals : Array[Mineral]

@export var hit_points : float = 5.0
var destroyed : bool = false
@onready var disappear_timer: Timer = $DisappearTimer
@onready var sprite_2d: Sprite2D = $Sprite2D

func hit(dmg : int):
	$Explosion.play()
	hit_points -= dmg
	#possible secondary effects like slowing?
	#hit sound
	if hit_points <= 0 and !destroyed:
		destroy()

func destroy():
	#destroyed sound
	destroyed = true
	sprite_2d.visible = false
	$StaticBody2D.queue_free()
	disappear_timer.start()
	for m in minerals:
		m.scatter()

func _ready() -> void:
	
	disappear_timer.timeout.connect(self.queue_free)
	if mineral_scenes.size() > 0:
		#for m in mineral_scenes:
		for i in range(hit_points):
			#grab a random mineral variant from the array
			var mineral = Globals.mineral_scenes.pick_random().instantiate()
			minerals.append(mineral)
			mineral.visible = false
			self.add_child(mineral)

func _physics_process(delta):
	if !destroyed:
		if clockwise:
			current_angle += orbital_velocity
		else:
			current_angle -= orbital_velocity
		
		global_position = get_parent().global_position + Vector2.from_angle(current_angle) * Globals.earth.global_position.distance_to(global_position)
		
		global_position = global_position.move_toward(Globals.earth.global_position, delta*falling_velocity)
		falling_velocity += delta*falling_modifier
