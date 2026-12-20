extends ItemList

@export var PrefabCard : PackedScene

var slot : CardSlot

func Show(pSlot):
	deselect_all()
	clear()
	slot = pSlot
	icon_mode = ICON_MODE_TOP		
	for card in slot.Cards :
		if card.FaceUp:
			add_icon_item(card.texture)
		else:
			add_icon_item(card.Backside)
		#var txt = spell.get_slice("/",4).get_slice(".",0)
		#set_item_tooltip(i, txt)

func _on_item_selected(index: int) -> void:
	CardManager.Hover.show()
	CardManager.Hover.slot = slot
	CardManager.Hover.index = index
	CardManager.Hover.texture = slot.Cards[index].texture
	hide()

func _process(_delta: float) -> void:
	if not visible:
		return
	if Input.is_action_pressed("Focus"):
		var hover_i = get_item_at_position(get_local_mouse_position())
		CardManager.Preview.texture = get_item_icon(hover_i)
		CardManager.Preview.show()
	else :
		CardManager.Preview.hide()


func _on_empty_clicked(_at_position: Vector2, _mouse_button_index: int) -> void:
	hide()
