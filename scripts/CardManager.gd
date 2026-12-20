class_name CardManager

extends Node2D

@onready var spell_pop = $Control/ItemListSC
@onready var ex_pop = $Control/ItemListEX
@onready var gen_pop = $Control/ItemList
@onready var search_menu: ItemList = $Control/Search

static var HZ : CardSlot
static var OZ : CardSlot
static var Hand : CardSlot
static var Preview
static var Hover

static var Instance : CardManager

func _ready() -> void:
	Instance = self
	HZ = $"P1/hz"
	OZ = $"P1/oz"
	Hand = $"P1/Hand"
	Preview = $Control/Preview
	Hover = $"Hover"

func AddCards(slot : CardSlot, cards : Array[Card]):
	for card in cards :
		slot.AddCard(card)
		card.Flip()

func Move(from : CardSlot, to : CardSlot, amount = 999, index = -1):
	if len(from.Cards) == 0 :
		return
	if index != -1:
		#todo make this work with index and amount (yagni)
		to.AddCard(from.Cards[index])
		from.RemoveCard(index)
	else: 
		var c = min(amount, len(from.Cards))
		for i in range(c):
			to.AddCard(from.Cards[-c + i])
			from.RemoveCard(-c + i)

func SetOption():
	print("figure out how to set options...")
	pass

func Flip(slot : CardSlot, index : int = -1):
	if index != -1:
		slot.Cards[index].Flip()
	else:
		for card in slot.Cards :
			card.Flip()
	slot.Update()

func Populate(slot : CardSlot):
	var pop = gen_pop
	if "sc" in slot.name :
		pop = spell_pop
	if slot.name == "ex":
		pop = ex_pop
	pop.slot = slot
	pop.show()
	slot.Update()

func Shuffle(slot : CardSlot):
	slot.Cards.shuffle()
	slot.Update()

func Search(slot):
	if len(slot.Cards) == 0:
		return
	search_menu.show()
	search_menu.Show(slot)
	
func Delete(slot):
	for card in slot.Cards:
		card.queue_free()
	slot.Cards.clear()
	slot.Update()

func Turn(slot):
	for card in slot.Cards:
		card.Rotate()
	slot.Update()
