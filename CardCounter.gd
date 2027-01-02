extends Label
@export var hand: CardSlot
@export var deck: CardSlot
@export var ex: CardSlot
@export var hz: CardSlot
@export var oz: CardSlot


func _process(_delta: float) -> void:
	text = "Hand : %s\nDeck : %s\nEX : %s\nHZ : %s\nOZ : %s\n" % [len(hand.Cards), len(deck.Cards),len(ex.Cards),len(hz.Cards),len(oz.Cards)]
