extends StaticBody2D

@export var orbital_velocity = 200
@export var falling_velocity = 1

var orbital_modifier = 1
@export var falling_modifier = 5

var clockwise = false

@export var tracer_on = false
var test_granularity = 0.2
var test_points = 15
@export var Tracer : Line2D 

func _physics_process(delta):
	var dir: Vector2 = ($"../Earth".global_position - global_position).normalized()
	var perp: Vector2 = Vector2(dir.y, -dir.x) if clockwise else Vector2(-dir.y, dir.x)

	global_position += perp * orbital_velocity * delta
	global_position = global_position.move_toward($"../Earth".global_position, delta*falling_velocity)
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
