extends MenuButton

var slot : CardSlot

@onready var HZ = $"../../P1/hz"
@onready var OZ = $"../../P1/oz"
@onready var hand = $"../../P1/Hand"

func Show(pslot : CardSlot):
	slot = pslot
	#todo determine options
	show_popup()

func _button_pressed():
	print("Hello world!")

func _ready():
	get_popup().id_pressed.connect(_on_item_menu_pressed)

func _on_item_menu_pressed(id: int):
	var man = get_tree().current_scene
	var option = get_popup().get_item_text(id) 
	match id :
		Options.DRAW:
			man.Move(slot, hand, 1)
		Options.FLIP:
			man.Flip(slot)
		Options.HZ:
			man.Move(slot, HZ)
		Options.OZ:
			man.Move(slot, OZ)
		Options.POPULATE:
			man.Populate(slot)
		Options.SEARCH:
			man.Search(slot)
		Options.TURN:
			man.Turn(slot)
		_:
			printerr("not recognized:", option)
	
