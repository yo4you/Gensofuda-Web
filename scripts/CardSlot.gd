extends Area2D
class_name CardSlot

signal cards_changed

@export_flags("TURN", "FLIP", "DRAW", "SEARCH", "POPULATE", "HZ", "OZ") var spell_targets = 0 
@export var Cards : Array[Card]

var mouse_hover 
var drag_start = Vector2.ZERO
@export var ID = 0

func _ready() -> void:
	CardManager.Instance.SlotDict[ID] = self

func Update():
	var i = 0
	var option = 0
	for i_card in Cards:
		if i_card is not Card:
			continue
		if i < 6 :
			i += 1
			
		if i_card.Option and get_parent().name == "board" and i_card.FaceUp:
			option += 1
			i_card.global_position = global_position + Vector2(0, option * 15).rotated(Cards[0].rotation)
		else :
			i_card.global_position = global_position + Vector2(0, i * 2)
	
		i_card.z_index = i
	cards_changed.emit()

func RemoveCard(n):
	Cards.remove_at(n)
	Update()
	
func AddCard(card : Card):
	if card.get_parent() :
		card.reparent(self)
	else :
		add_child(card)
		
	if card.Option and (get_parent().name == "board"):
		move_child(card, len(Cards.filter(func(fcard): return fcard.Option)))
		Cards.push_front(card)
	else:
		Cards.append(card)
	Update()

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	var menu = $"../../Control/menu"
	if get_viewport().gui_get_focus_owner():
		return

	# lmb pressed
	if event is InputEventMouseButton and event.button_index and event.button_index == MOUSE_BUTTON_LEFT:
		drag_start = get_viewport().get_mouse_position()
		if event.is_released() and menu:
			if CardManager.Hover.slot and CardManager.Hover.slot != self:
				if CardManager.Hover.slot.get_parent().name == "board" and CardManager.Hover.index == -1:
					CardManager.Instance.Move(CardManager.Hover.slot, self)
				else:
					CardManager.Instance.Move(CardManager.Hover.slot, self, 1, CardManager.Hover.index)
			elif drag_start != Vector2.ZERO :
					menu.set_position(get_viewport().get_mouse_position())
					menu.show()
					menu.Show(self)
			CardManager.Hover.Stop()
			drag_start = Vector2.ZERO

func _process(_delta: float) -> void:
	if not mouse_hover:
		return
		
	if get_viewport().gui_get_focus_owner():
		return
		
	if Input.is_action_pressed("Focus") and len(Cards):
		var preview = Cards[-1]
		var pos = get_local_mouse_position().y
		var opts = Cards.filter(func(card): return card.Option)
		
		if len(opts) :
			if pos > 0:
				preview = opts[0]
			if pos > 10 and len(opts) > 1:
				preview = opts[1]
			if pos > 20 and len(opts) > 2:
				preview = opts[2]
			if pos > 25 and len(opts) > 3:
				preview = opts[3]
		
		CardManager.Preview.show()
		CardManager.Preview.texture = preview.texture
	else :
		CardManager.Preview.hide()
	
	
	if CardManager.Hand_UI.selected != -1:
		return
	
	if drag_start != Vector2.ZERO and drag_start.distance_to(get_viewport().get_mouse_position()) > 10 and len(Cards):
		CardManager.Hover.show()
		CardManager.Hover.slot = self
		CardManager.Hover.texture = Cards[-1].texture
		drag_start = Vector2.ZERO
		
	if Input.is_action_just_pressed("Default"):
		pass
	if Input.is_action_just_pressed("Delete"):
		CardManager.Instance.Delete(self)
	if Input.is_action_just_pressed("Draw"):
		CardManager.Instance.Move(self, CardManager.Hand, 1)
	if Input.is_action_just_pressed("Flip"):
		CardManager.Instance.Flip(self)
	if Input.is_action_just_pressed("HZ"):
		CardManager.Instance.Move(self, CardManager.HZ)
	if Input.is_action_just_pressed("OZ"):
		CardManager.Instance.Move(self, CardManager.OZ)
	if Input.is_action_just_pressed("Rotate"):
		CardManager.Instance.Turn(self)
	if Input.is_action_just_pressed("Search"):
		CardManager.Instance.Search(self)
	if Input.is_action_just_pressed("Shuffle"):
		CardManager.Instance.Shuffle(self, randi())
	if Input.is_action_just_pressed("Populate"):
		CardManager.Instance.Populate(self)

func _on_mouse_entered() -> void:
	mouse_hover = true


func _on_mouse_exited() -> void:
	mouse_hover = false
