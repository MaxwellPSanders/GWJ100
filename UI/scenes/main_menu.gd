extends Control

@onready var play : Button = $MarginContainer/VBoxContainer/PLAY
@onready var credits : Button = $MarginContainer/VBoxContainer/CREDITS
@onready var back : Button = $credits/BACK
@onready var menu_container = $MarginContainer
@onready var credits_container = $credits
@export var is_game_over : bool = false

# Called when the node enters the scene tree for the first time.
func _ready():
	play.button_up.connect(_on_play)
	credits.button_up.connect(_on_credits)
	back.button_up.connect(_on_back)
	if is_game_over:
		$MarginContainer/VBoxContainer/RichTextLabel.text = "THE EARTH WAS DESTROYED AFTER SURVIVING " + str(Globals.current_level-1) + " WAVES OF ASTEROIDS."
	else:
		$MarginContainer/VBoxContainer/HOWTO.button_up.connect(_on_howto)
		$howto/BACK.button_up.connect(_on_howto_back)

func _on_play():
	if is_game_over:
		Globals.reset_game()
		SceneTransition.change_scene("res://UI/scenes/main_menu.tscn")
	else:
		SceneTransition.change_scene("res://node_2d.tscn")

func _on_howto():
	menu_container.visible = false
	$howto.visible = true

func _on_credits():
	menu_container.visible = false
	credits_container.visible = true

func _on_howto_back():
	menu_container.visible = true
	$howto.visible = false
	

func _on_back():
	menu_container.visible = true
	credits_container.visible = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
