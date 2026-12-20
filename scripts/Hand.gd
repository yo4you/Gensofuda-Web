extends ScrollContainer
@export var PrefabCard : PackedScene
var target = 600
var forceHide = false
@onready var cards_ui: HBoxContainer = $Cards

var selected = -1	

func _on_mouse_entered() -> void:
	if forceHide:
		return
	target = 350 

func _on_mouse_exited() -> void:
	target = 600 

func SetForceHide(val : bool):
	forceHide = val
	target = 600

func Select(i):
	selected = i
	print(i)


func _process(delta: float) -> void:
	position.y = lerpf(position.y, target, 5 * delta)
		
	#if drag_start != Vector2.ZERO and drag_start.distance_to(get_viewport().get_mouse_position()) > 10  and len(Cards):
		#CardManager.Hover.show()
		#CardManager.Hover.slot = self
		#CardManager.Hover.texture = Cards[-1].texture
		#drag_start = Vector2.ZERO
		#
	#if Input.is_action_pressed("Focus") and len(Cards):
		#CardManager.Preview.show()
		#CardManager.Preview.texture = Cards[-1] .texture
	#else :
		#CardManager.Preview.hide()

	if Input.is_action_just_pressed("Delete"):
		CardManager.Instance.Delete(self)
	if Input.is_action_just_pressed("Flip"):
		CardManager.Instance.Flip(CardManager.Hand, selected)
	if Input.is_action_just_pressed("HZ"):
		CardManager.Instance.Move(CardManager.Hand, CardManager.HZ, 1, selected)
	if Input.is_action_just_pressed("OZ"):
		CardManager.Instance.Move(CardManager.Hand, CardManager.OZ, 1, selected)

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
