extends Control

@onready var img_left = $"../Preview"
@onready var Preview = $"../Preview"

@onready var item_list: ItemList = $ItemListShow
@onready var counter: Label = $HBoxContainer/count
@onready var search: LineEdit = $HBoxContainer/search


var slot : CardSlot
var has_mouse

func Show(pslot : CardSlot):
	item_list.grab_focus()
	item_list.grab_click_focus()
	search.clear()
	item_list.clear()
	slot = pslot
	var i = 0
	counter.text = str(len(slot.Cards))
	
	for card in slot.Cards :
		if card.FaceUp:
			i = item_list.add_icon_item(card.texture)
		else:
			i = item_list.add_icon_item(card.Backside)
		item_list.set_item_tooltip(i, card.name)


func _process(_delta: float) -> void:
	if not visible:
		return
	var posrel = (get_local_mouse_position() / size)
	if (max(posrel.x, posrel.y) > 1 or min(posrel.x, posrel.y) < 0) and Input.is_action_pressed("Click"):
		hide()
	if Input.is_action_pressed("Focus"):
		var hover_i = item_list.get_item_at_position(get_local_mouse_position())
		Preview.texture = item_list.get_item_icon(hover_i)
		Preview.show()
	else :
		Preview.hide()
 
func _on_item_list_show_item_selected(index: int) -> void:
	CardManager.Hover.show()
	CardManager.Hover.slot = slot
	var cindex = 0
	
	for c in slot.Cards:
		if c.name == item_list.get_item_tooltip(index):
			break
		else:
			cindex += 1
			
	CardManager.Hover.index = cindex
	CardManager.Hover.texture = slot.Cards[cindex].texture
	hide()


func _on_close_button_up() -> void:
	hide()



func Filter(search_term):
	item_list.icon_mode = item_list.ICON_MODE_TOP
	item_list.clear()
	
	var fuzzy := FuzzySearch.new()
	fuzzy.filter_low_scores = true
	
	var names = {}
	
	var i = 0
	for card in slot.Cards: 
		names[card.name] = i
		i += 1
		
	var hits = fuzzy.search_all(search_term, names.keys())
	var hit_targets = []
	
	for hit in hits:
		hit_targets.append(hit.target)
		
	if len(hits) == 0 :
		hit_targets = names
	
	for hit in hit_targets :
		var index = names[hit]
		
		var icon = slot.Cards[index]
		var show_i = -1
		if slot.Cards[index].FaceUp:
			show_i = item_list.add_icon_item(icon.texture)
		else:
			show_i = item_list.add_icon_item(icon.Backside)

		item_list.set_item_tooltip(show_i, hit)
	
func _on_line_edit_text_changed(new_text: String) -> void:
	Filter(new_text)
