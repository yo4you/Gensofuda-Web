extends ScrollContainer
@export var PrefabCard : PackedScene
var target = 600
var forceHide = false
@onready var cards_ui: HBoxContainer = $Cards
@onready var hand_color_bar: Control = $"../HandColorBar"

var selected = -1
var has_mouse = false

func _on_mouse_entered() -> void:
	HandUp()

func _on_mouse_exited() -> void:
	HandDown() 

func HandDown():
	has_mouse = false
	target = 600 

func HandUp():
	has_mouse = true
	if forceHide:
		return
	target = 350  

func SetForceHide(val : bool):
	forceHide = val
	target = 600

func Select(i):
	selected = i

func _process(delta: float) -> void:
	print(get_viewport().gui_get_focus_owner())
	
	position.y = lerpf(position.y, target, 5 * delta)
	hand_color_bar.visible = has_mouse

	#if CardManager.Hover.visible:
	#	HandDown()
	if selected != -1:
		if Input.is_action_just_pressed("Delete"):
			CardManager.Instance.Delete(self)
		if Input.is_action_just_pressed("Flip"):
			CardManager.Instance.Flip(CardManager.Hand, selected)
		if Input.is_action_just_pressed("HZ"):
			CardManager.Instance.Move(CardManager.Hand, CardManager.HZ, 1, selected)
		if Input.is_action_just_pressed("OZ"):
			CardManager.Instance.Move(CardManager.Hand, CardManager.OZ, 1, selected)
			
	if has_mouse and Input.is_action_just_released("Click"):
		if CardManager.Hover.slot and CardManager.Hover.slot != self:
			CardManager.Instance.Move(CardManager.Hover.slot, CardManager.Hand, 1)
		CardManager.Hover.Stop()
	
	if has_mouse and Input.is_action_just_pressed("Click"):
		if selected != -1:
			HandDown()
			CardManager.Hover.show()
			CardManager.Hover.slot = CardManager.Hand
			CardManager.Hover.index = selected
			CardManager.Hover.texture = CardManager.Hand.Cards[selected].texture

func _on_hand_cards_changed() -> void:
	for card in cards_ui.get_children():
		card.queue_free()
	var i = 0
	for card in CardManager.Hand.Cards :
		var new_card : Card = PrefabCard.instantiate()
		cards_ui.add_child(new_card)
		new_card.Backside = card.Backside
		new_card.texture = card.texture
		new_card.FaceUp = card.FaceUp
		new_card.mouse_entered.connect(func(): Select(i))
		i += 1
	selected = -1


#func _on_gui_input(event: InputEvent) -> void:
#	if not has_mouse:
#		return
#	if event is InputEventMouseButton and event.button_index and event.button_index == MOUSE_BUTTON_LEFT:
#		if event.is_released():
#			if CardManager.Hover.slot and CardManager.Hover.slot != self:
#				CardManager.Instance.Move(CardManager.Hover.slot, CardManager.Hand, 1)
#			CardManager.Hover.Stop()
#		elif selected != -1:
#			CardManager.Hover.show()
#			CardManager.Hover.slot = CardManager.Hand
#			CardManager.Hover.index = selected
#			CardManager.Hover.texture = CardManager.Hand.Cards[selected].texture
