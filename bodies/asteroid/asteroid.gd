class_name Asteroid
extends StaticBody2D

@export var orbital_velocity = 100
@export var falling_velocity = 1

var orbital_modifier = 1
@export var falling_modifier = 5

var clockwise = false

@export var tracer_on = false
var test_granularity = 0.2
var test_points = 15
@export var Tracer : Line2D 

#this could be moved to globals, and all asteroids could pull from mineral banks
@export var mineral_scenes : Array[PackedScene]
var minerals : Array[Mineral]

@export var hit_points : int = 5
var destroyed : bool = false
@onready var disappear_timer: Timer = $DisappearTimer
@onready var sprite_2d: Sprite2D = $Sprite2D

func hit(dmg : int):
	hit_points -= dmg
	#possible secondary effects like slowing?
	#hit sound
	if hit_points <= 0 and !destroyed:
		destroy()

func destroy():
	#destroyed sound
	destroyed = true
	sprite_2d.visible = false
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
		var dir: Vector2 = (Globals.earth.global_position - global_position).normalized()
		var perp: Vector2 = Vector2(dir.y, -dir.x) if clockwise else Vector2(-dir.y, dir.x)

		global_position += perp * orbital_velocity * delta
		global_position = global_position.move_toward(Globals.earth.global_position, delta*falling_velocity)
		falling_velocity += delta*falling_modifier

		Tracer.clear_points()
		#print(delta)
		if tracer_on:
			var test_point : Vector2 = global_position
			Tracer.add_point(to_local(test_point))
			var test_falling_velocity = falling_velocity
			var test_falling_modifier = falling_modifier
			
			for i in range(test_points):
				var test_dir: Vector2 = ($"../Earth".global_position - test_point).normalized()
				var test_perp: Vector2 = Vector2(test_dir.y, -test_dir.x) if clockwise else Vector2(-test_dir.y, test_dir.x)
				test_point += test_perp * orbital_velocity * test_granularity
				test_point = test_point.move_toward($"../Earth".global_position, test_granularity*test_falling_velocity)
				test_falling_velocity += test_granularity*test_falling_modifier
				if test_point.distance_to($"../Earth".global_position) < 0.1:
					break	
				Tracer.add_point(to_local(test_point))

	#print(global_position,Tracer.points)
