extends Area2D
class_name CardSlot
@export_flags("TURN", "FLIP", "DRAW", "SEARCH", "POPULATE", "HZ", "OZ") var spell_targets = 0 
@export var Cards : Array[Card]
@onready var Preview = $"../../Control/Preview"

func RemoveCard(n):
	Cards.remove_at(n)
	var i = 0
	for i_card in Cards:
		if i < 6 :
			i += 1
		i_card.global_position = global_position + Vector2(0, i * 2)


func AddCard(card):
	add_child(card)
	Cards.append(card)
	var i = 0
	for i_card in Cards:
		if i < 6 :
			i += 1
		i_card.global_position = global_position + Vector2(0, i * 2)

func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	var menu = $"../../Control/menu"
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.is_released() and menu:
		#menu.get_popup().allow_search = true
		#menu.get_popup().search_bar_enabled = true
		
		#menu.get_popup().add_item("aaa")
		menu.slot = self
		menu.set_position(get_viewport().get_mouse_position())
		menu.show_popup()
		#get_tree().current_scene.PrintCards()
	if (Cards):
		if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_RIGHT and event.is_pressed() and menu:
			Preview.show()
			Preview.texture = Cards[-1] .texture
		elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_RIGHT and event.is_released() and menu:
			Preview.hide()
