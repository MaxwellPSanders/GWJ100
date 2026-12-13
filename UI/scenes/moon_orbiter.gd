extends Node2D

@onready var moon_sprite = $MoonSprite

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	self.rotate(delta*.1)
	moon_sprite.rotate(-delta*.1)
