class_name Shop
extends Panel

@onready var anim : AnimationPlayer= $"../AnimationPlayer"
@onready var next = $MarginContainer/Panel/Shop/VBoxContainer/NEXT
@onready var to_shop = $MarginContainer/Panel/Paper/VBoxContainer/TO_SHOP
@onready var buy_shield_button : Button = $MarginContainer/Panel/Shop/VBoxContainer/MarginContainer/ITEMS2/BuyShield
@onready var buy_satellite_button : Button = $"MarginContainer/Panel/Shop/VBoxContainer/MarginContainer/ITEMS2/Buy Satellite"
@onready var shield_label = $MarginContainer/Panel/Shop/VBoxContainer/MarginContainer/ITEMS2/BuyShield/shield_label
@onready var sat_label = $"MarginContainer/Panel/Shop/VBoxContainer/MarginContainer/ITEMS2/Buy Satellite/sat_label"

var shield_price : int = 250
var satellite_price : int = 100

# Called when the node enters the scene tree for the first time.
func _ready():
	Globals.shop_ui = self
	to_shop.button_up.connect(_news_to_shop)
	next.button_up.connect(_shop_to_next)
	buy_shield_button.button_up.connect(_buy_shield)
	buy_satellite_button.button_up.connect(_buy_satellite)
	
	set_prices()
	
func set_prices():
	shield_price = 15 + 10*Globals.shields_bought
	satellite_price = 10 + 10*(Globals.num_satellites-3)
	buy_shield_button.text = "RESTORE SHIELD: " + str(shield_price) + "♦"
	shield_label.text = str(Globals.shields) + "/3"
	buy_satellite_button.text = "ADD SATELLITE: " + str(satellite_price) + "♦"
	sat_label.text = str(Globals.num_satellites) + "/50"

func _buy_shield():
	print("buying shield")
	if Globals.minerals_count >= shield_price and Globals.shields < 3:
		print("buying shield")
		Globals.minerals_count -= shield_price
		Globals.shields += 1
		#play purchase noise
		Globals.earth.audio_stream_player.pitch_scale = 1.0
		Globals.earth.audio_stream_player.play()
		Globals.shields_display.set_shields()
		shield_label.text = str(Globals.shields) + "/3"
		set_prices()
		Globals.minerals_display.update(Globals.minerals_count)
	else:
		print("not buying shield")
		pass
		Globals.earth.audio_stream_player.pitch_scale = 0.5
		Globals.earth.audio_stream_player.play()
		#play failed purchase noise

func _buy_satellite():
	print("buying sat")
	if Globals.minerals_count >= satellite_price and Globals.num_satellites < 50:
		print("buying sat")
		Globals.minerals_count -= satellite_price
		Globals.num_satellites += 1
		sat_label.text = str(Globals.num_satellites) + "/50"
		#play purchase noise
		Globals.earth.audio_stream_player.pitch_scale = 1.0
		Globals.earth.audio_stream_player.play()
		set_prices()
		Globals.minerals_display.update(Globals.minerals_count)
	else:
		print("not buying sat")
		pass
		#play failed purchase noise
		Globals.earth.audio_stream_player.pitch_scale = 0.5
		Globals.earth.audio_stream_player.play()

func to_news():
	anim.play("spin_in")

func _news_to_shop():
	if !anim.is_playing():
		anim.play("disappear")
	
func _shop_to_next():
	print(Globals.shields)
	print(Globals.num_satellites)
	if !anim.is_playing():
		anim.play("next_wave")
		Globals.in_shop = false
		Globals.earth.init_satellites()
		Globals.weapon_select.refresh_weapons()
		Globals.generate_level.emit()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
