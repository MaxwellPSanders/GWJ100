class_name Shop
extends Panel

@onready var anim : AnimationPlayer= $"../AnimationPlayer"
@onready var next = $MarginContainer/Panel/Shop/VBoxContainer/NEXT
@onready var to_shop = $MarginContainer/Panel/Paper/VBoxContainer/TO_SHOP
@onready var buy_shield_button : Button = $MarginContainer/Panel/Shop/VBoxContainer/MarginContainer/ITEMS2/BuyShield
@onready var buy_satellite_button : Button = $"MarginContainer/Panel/Shop/VBoxContainer/MarginContainer/ITEMS2/Buy Satellite"

# Called when the node enters the scene tree for the first time.
func _ready():
	Globals.shop_ui = self
	to_shop.button_up.connect(_news_to_shop)
	next.button_up.connect(_shop_to_next)
	buy_shield_button.button_up.connect(_shop_to_next)
	buy_satellite_button.button_up.connect(_shop_to_next)

func _buy_shield():
	pass

func _buy_satellite():
	pass

func to_news():
	anim.play("spin_in")

func _news_to_shop():
	if !anim.is_playing():
		anim.play("disappear")
	
func _shop_to_next():
	if !anim.is_playing():
		anim.play("next_wave")
		Globals.in_shop = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
