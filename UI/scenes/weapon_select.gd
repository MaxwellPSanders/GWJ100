class_name WeaponSelect
extends VBoxContainer

@onready var default_button : PackedScene = preload("res://UI/scenes/weapon_button.tscn")
var buttons : Array[Button]
var highlight_index : int = 0

# Called when the node enters the scene tree for the first time.
func _ready():
	Globals.weapon_select = self
	Globals.earth.weapon_changed.connect(_switch_weapon)
	Globals.earth.weapon_added.connect(_add_weapon)
	refresh_weapons()

func refresh_weapons():
	if Globals.earth.satellites[0] != null:
		for button in buttons:
			button.queue_free()
		buttons = []
		for weapon in Globals.earth.satellites[0].weapons:
			if weapon.unlocked:
				_add_weapon(weapon.name_label)
		_switch_weapon(0)

func _add_weapon(label_name : String):
	var new_button = default_button.instantiate() as CheckButton
	new_button.text = label_name
	buttons.append(new_button)
	new_button.button_up.connect(_switch_weapon.bind(buttons.find(new_button)))
	self.add_child(new_button)

func _switch_weapon(w : int):
	if w < buttons.size():
		Globals.earth.active_weapon = w
		buttons[highlight_index].button_pressed = false
		highlight_index = w
		buttons[highlight_index].button_pressed = true
