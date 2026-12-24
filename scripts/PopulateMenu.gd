extends Control

@onready var img_left = $"../Preview"
@onready var Preview = $"../Preview"

@export var isSpell : bool
@export var isEx : bool
@onready var item_list: ItemList = $ItemList
@onready var counter: Label = $HBoxContainer/count

var slot : CardSlot
var has_mouse
var collection_dict
var collection_arr = []
var selected_count = 0

func _ready() -> void:
	item_list.icon_mode = item_list.ICON_MODE_TOP
	collection_dict = CardManager.Instance.GetDolls()
	if isSpell :
		collection_dict = CardManager.Instance.GetSpells()
	if isEx : 
		collection_dict = CardManager.Instance.GetEx()
			
	for spell in collection_dict :
		var card : Card = collection_dict[spell].instantiate()
		collection_arr.append(collection_dict[spell])
		var i = item_list.add_item("0", card.texture, false)
		item_list.set_item_tooltip(i, card.name)
		card.free()
#func _on_item_selected(index: int) -> void:
	#var man : CardManager = get_tree().current_scene 
	#var new_cards : Array[Card] = []
	#
	#var newcard : Card = load(collection[index]).instantiate()
	#new_cards.append(newcard)
	#man.AddCards(slot, new_cards)
	#Preview.hide()
	#hide()

func PopFor(pslot : CardSlot):
	slot = pslot
	item_list.deselect_all()

func Close():
	CardManager.Instance.Delete(slot)

	for i in range(item_list.item_count):
		var n = item_list.get_item_text(i).to_int()
		for j in range(n):
			var c = collection_arr[i].instantiate()
			slot.AddCard(c)
			c.Flip()
	hide()

func ToTxt() -> String:
	var outp : String = ""
	
	return outp

func _process(_delta: float) -> void:
	if not visible:
		return
	var posrel = (get_local_mouse_position() / size)
	if (max(posrel.x, posrel.y) > 1 or min(posrel.x, posrel.y) < 0) and Input.is_action_pressed("Click"):
		Close()
	if Input.is_action_pressed("Focus"):
		var hover_i = item_list.get_item_at_position(get_local_mouse_position())
		Preview.texture = item_list.get_item_icon(hover_i)
		Preview.show()
	else :
		Preview.hide()

func _on_item_list_item_clicked(index: int, at_position: Vector2, mouse_button_index: int) -> void:
	if (mouse_button_index == 1):
		item_list.set_item_text(index, str(item_list.get_item_text(index).to_int() + 1))
		Count(1)
	if (mouse_button_index == 2 and item_list.get_item_text(index).to_int() != 0):
		item_list.set_item_text(index, str(max(0, item_list.get_item_text(index).to_int() - 1)))
		Count(-1)

func Count(diff):
	selected_count += diff
	counter.text = "  %s CARDS" % selected_count 

func _on_close_button_up() -> void:
	Close()
