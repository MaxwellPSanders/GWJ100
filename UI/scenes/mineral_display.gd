class_name MineralsDisplay
extends Panel

@onready var count = $MarginContainer/HBoxContainer/COUNT

# Called when the node enters the scene tree for the first time.
func _ready():
	Globals.minerals_display = self

func update(minerals : int):
	count.text = "%05d♦" % minerals
