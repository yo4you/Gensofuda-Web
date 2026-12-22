extends Control

@onready var img_left = $"../Preview"
@onready var Preview = $"../Preview"

@export var isSpell : bool
@export var isEx : bool
@onready var item_list: ItemList = $ItemList

var slot : CardSlot
var has_mouse
var collection

func _ready() -> void:
	item_list.icon_mode = item_list.ICON_MODE_TOP
	collection = CardManager.Instance.GetDolls()
	if isSpell :
		collection = CardManager.Instance.GetSpells()
	if isEx : 
		collection = CardManager.Instance.GetEx()
			
	for spell in collection :
		var card : Card = collection[spell].instantiate()
		var i = item_list.add_item("0", card.texture, false)
		item_list.set_item_tooltip(i, card.name)

func _on_item_selected(index: int) -> void:
	var man : CardManager = get_tree().current_scene 
	var new_cards : Array[Card] = []
	
	var newcard : Card = load(collection[index]).instantiate()
	new_cards.append(newcard)
	man.AddCards(slot, new_cards)
	Preview.hide()
	hide()

func PopFor(pslot : CardSlot):
	slot = pslot
	item_list.deselect_all()

func _process(_delta: float) -> void:
	if not visible:
		return
	if Input.is_action_pressed("Focus"):
		var hover_i = item_list.get_item_at_position(get_local_mouse_position())
		Preview.texture = item_list.get_item_icon(hover_i)
		Preview.show()
	else :
		Preview.hide()

func _on_item_list_item_clicked(index: int, at_position: Vector2, mouse_button_index: int) -> void:
	item_list.set_item_text(index, str(item_list.get_item_text(index).to_int() + 1))


func _on_mouse_entered() -> void:
	has_mouse = true


func _on_mouse_exited() -> void:
	has_mouse = false


func _on_focus_exited() -> void:
	print("ah")
