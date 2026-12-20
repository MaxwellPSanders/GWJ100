extends Control

@export var item_name : String
@export var color : Color
@onready var panel = $MarginContainer/VBoxContainer/Panel

# Called when the node enters the scene tree for the first time.
func _ready():
	panel.modulate = color


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
