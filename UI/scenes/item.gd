extends Control

@export var item_name : String
@export var color : Color
@onready var panel = $MarginContainer/VBoxContainer/Panel
@onready var button = $MarginContainer/VBoxContainer/Panel/Button
@export var red : bool = false
@export var green : bool = false
@export var blue : bool = false
var price : int = 5
@onready var price_label = $MarginContainer/VBoxContainer/PRICE

# Called when the node enters the scene tree for the first time.
func _ready():
	panel.modulate = color
	button.button_up.connect(buy_upgrade)
	calc_price()

func calc_price():
	if red:
		price = 5+5*Globals.red_purchased
	if green:
		price = 5+5*Globals.green_purchased
	if blue:
		price = 10+10*Globals.blue_purchased
	price_label.text = "PRICE " + str(price) + "♦"
	Globals.minerals_display.update(Globals.minerals_count)

func buy_upgrade():
	if red:
		print("buying red")
		if Globals.minerals_count >= price:
			print("buying red")
			Globals.minerals_count -= price
			Globals.red_purchased += 1
			#play purchase noise
			Globals.earth.audio_stream_player.pitch_scale = 1.0
			Globals.earth.audio_stream_player.play()
			calc_price()
		else:
			print("not buying red")
			pass
			#play failed purchase noise
			Globals.earth.audio_stream_player.pitch_scale = 0.5
			Globals.earth.audio_stream_player.play()
	if green:
		print("buying green")
		if Globals.minerals_count >= price:
			print("buying green")
			Globals.minerals_count -= price
			Globals.green_purchased += 1
			#play purchase noise
			Globals.earth.audio_stream_player.pitch_scale = 1.0
			Globals.earth.audio_stream_player.play()
			calc_price()
		else:
			print("not buying green")
			pass
			#play failed purchase noise
			Globals.earth.audio_stream_player.pitch_scale = 0.5
			Globals.earth.audio_stream_player.play()
	if blue:
		print("buying blue")
		if Globals.minerals_count >= price and Globals.blue_purchased < 3:
			print("buying blue")
			Globals.minerals_count -= price
			Globals.blue_purchased += 1
			#play purchase noise
			Globals.earth.audio_stream_player.pitch_scale = 1.0
			Globals.earth.audio_stream_player.play()
			calc_price()
		else:
			print("not buying blue")
			pass
			#play failed purchase noise
			Globals.earth.audio_stream_player.pitch_scale = 0.5
			Globals.earth.audio_stream_player.play()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
