extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready():
	Globals.mouse_target_zone = self
	Globals.connect_mouse_target_zone()
