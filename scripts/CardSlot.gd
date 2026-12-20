extends Area2D
class_name CardSlot
@export_flags("TURN", "FLIP", "DRAW", "SEARCH", "POPULATE", "HZ", "OZ") var spell_targets = 0 
@export var Cards : Array[Card]

@onready var HZ = $"../../P1/hz"
@onready var OZ = $"../../P1/oz"
@onready var hand = $"../../P1/Hand"
@onready var Preview = $"../../Control/Preview"

var mouse_hover 
var drag_start = Vector2.ZERO

func RemoveCard(n):
	Cards.remove_at(n)
	Update()

func Update():
	var i = 0
	for i_card in Cards:
		if i < 6 :
			i += 1
		i_card.global_position = global_position + Vector2(0, i * 2)

func AddCard(card):
	add_child(card)
	Cards.append(card)
	Update()

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	var menu = $"../../Control/menu"
	# lmb pressed
	if event is InputEventMouseButton and event.button_index:
		drag_start = get_viewport().get_mouse_position()
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.is_released() and menu:
		if drag_start != Vector2.ZERO :
			menu.set_position(get_viewport().get_mouse_position())
			menu.show()
			menu.Show(self)
		drag_start = Vector2.ZERO
	# rmb pressed
	if (Cards):
		if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_RIGHT and event.is_pressed() and menu:
			Preview.show()
			Preview.texture = Cards[-1] .texture
		elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_RIGHT and event.is_released() and menu:
			Preview.hide()

func _process(_delta: float) -> void:
	if not mouse_hover:
		return
	var man : CardManager = get_tree().current_scene 

	if Input.is_action_pressed("Focus") and len(Cards):
		Preview.show()
		Preview.texture = Cards[-1] .texture
	else :
		Preview.hide()

	if Input.is_action_just_pressed("Default"):
		pass
	if Input.is_action_just_pressed("Delete"):
		man.Delete(self)
	if Input.is_action_just_pressed("Draw"):
		man.Move(self, hand, 1)
	if Input.is_action_just_pressed("Flip"):
		man.Flip(self)
	if Input.is_action_just_pressed("HZ"):
		man.Move(self, HZ)
	if Input.is_action_just_pressed("OZ"):
		man.Move(self, OZ)
	if Input.is_action_just_pressed("Rotate"):
		man.Turn(self)
	if Input.is_action_just_pressed("Search"):
		man.Search(self)
	if Input.is_action_just_pressed("Shuffle"):
		man.Search(self)
	if Input.is_action_just_pressed("Populate"):
		man.Populate(self)

func _on_mouse_entered() -> void:
	mouse_hover = true


func _on_mouse_exited() -> void:
	mouse_hover = false
