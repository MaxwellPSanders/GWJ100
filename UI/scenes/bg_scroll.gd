extends Control

@onready var fog_1 : TextureRect = $fog
@onready var fog_2 : TextureRect = $fog2
@onready var stars_1 : TextureRect = $stars
@onready var stars_2 : TextureRect = $stars2

@export var fog_speed : float = 5.0
@export var star_speed : float = 10.0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	fog_1.position.x -= delta * fog_speed
	fog_2.position.x -= delta * fog_speed
	stars_1.position.x -= delta * star_speed
	stars_2.position.x -= delta * star_speed
	
	if fog_1.position.x < -4528:
		fog_1.position.x = 4528
	if fog_2.position.x < -4528:
		fog_2.position.x = 4528
	if stars_1.position.x < -2750:
		stars_1.position.x = 2750
	if stars_2.position.x < -2750:
		stars_2.position.x = 2750
