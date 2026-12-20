extends CheckBox


# Called when the node enters the scene tree for the first time.
func _ready():
	self.toggled.connect(_on_toggle)

func _on_toggle(x : bool):
	Globals.music.playing = x
