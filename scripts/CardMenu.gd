extends MenuButton

var slot : CardSlot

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
			man.Move(slot, CardManager.Hand, 1)
		Options.FLIP:
			man.Flip(slot)
		Options.HZ:
			man.Move(slot, CardManager.HZ)
		Options.OZ:
			man.Move(slot, CardManager.OZ)
		Options.POPULATE:
			man.Populate(slot)
		Options.SEARCH:
			man.Search(slot)
		Options.TURN:
			man.Turn(slot)
		Options.SHUFFLE:
			man.Shuffle(slot)
		Options.DISMISS:
			#todo ex cards go to ex deck
			man.Move(slot, CardManager.Deck)
		_:
			printerr("not recognized:", option)
	
