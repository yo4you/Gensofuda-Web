class_name CardManager

extends Node2D

@onready var spell_pop = $Control/ItemListSC
@onready var ex_pop = $Control/ItemListEX
@onready var gen_pop = $Control/ItemList

func AddCards(slot : CardSlot, cards : Array[Card]):
	for card in cards :
		slot.AddCard(card)
		card.Flip()

func Move(from : CardSlot, to : CardSlot, amount = 999, index = -1):
	if len(from.Cards) == 0 :
		return
	if index :
		#todo make this work with index and amount (yagni)
		to.AddCard(from.Cards[index])
		from.Cards.remove_at(index)
	else: 
		var c = min(amount, len(from.Cards))
		for i in range(c):
			to.AddCard(from.Cards[-c + i])
			from.Cards.remove_at(-c + i)

func SetOption():
	print("figure out how to set options...")
	pass

func Flip(slot : CardSlot):
	for card in slot.Cards :
		card.Flip()

func Populate(slot : CardSlot):
	var pop = gen_pop
	if "sc" in slot.name :
		pop = spell_pop
	if slot.name == "ex":
		pop = ex_pop
	pop.slot = slot
	pop.show()

func Shuffle(slot : CardSlot):
	slot.Cards.shuffle()
	slot.Update()

func Search(_slot):
	print("serc")

func Delete(slot):
	for card in slot.Cards:
		card.queue_free()
	slot.clear()

func Turn(slot):
	for card in slot.Cards:
		card.Rotate()
