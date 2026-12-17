extends Node2D

@onready var spell_pop = $Control/ItemListSC
@onready var ex_pop = $Control/ItemListEX
@onready var gen_pop = $Control/ItemList

func Move(from : CardSlot, to : CardSlot, amount = 999):
	var c = min(amount, len(from.Cards))
	for i in range(c):
		to.AddCard(from.Cards[-c + i])
		from.Cards.remove_at(-c + i)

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


func Search(slot):
	print("serc")


func Turn(slot):
	print("turn")

		
