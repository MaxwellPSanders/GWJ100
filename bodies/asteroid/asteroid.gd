extends StaticBody2D

var orbital_velocity = 200
var falling_velocity = 1

var orbital_modifier = 1
var falling_modifier = 5

var clockwise = false

func _process(delta):
	var dir: Vector2 = ($"../Earth".global_position - global_position).normalized()
	var perp: Vector2 = Vector2(dir.y, -dir.x) if clockwise else Vector2(-dir.y, dir.x)

	global_position += perp * orbital_velocity * delta
	global_position = global_position.move_toward($"../Earth".global_position, delta*falling_velocity)
	falling_velocity += delta*falling_modifier
