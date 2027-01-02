class_name CardManager

extends Node2D

@onready var spell_pop = $Control/ItemListSC
@onready var ex_pop = $Control/ItemListEX
@onready var gen_pop = $Control/ItemList
@onready var search_menu: VBoxContainer = $Control/Search

var cards_rc = [
	"res://cards_gen/7-Colored_Grimoire_Skill_Curio.tscn",
	"res://cards_gen/7-Colored_Phalanx_Skill_Curio.tscn",
	"res://cards_gen/7-Colored_Prodigy_Hex__Doll.tscn",
	"res://cards_gen/7-Colored_Puppeteer_Hex__Doll.tscn",
	"res://cards_gen/7-Colored_Puppet_BLK_Gear__Doll.tscn",
	"res://cards_gen/7-Colored_Puppet_BLU_Gear__Doll.tscn",
	"res://cards_gen/7-Colored_Puppet_Goliath_Gear__Doll.tscn",
	"res://cards_gen/7-Colored_Puppet_RED_Gear__Doll.tscn",
	"res://cards_gen/7-Colored_Saber_Option__Skill_Curio.tscn",
	"res://cards_gen/7-Colored_Shots_Option__Skill_Curio.tscn",
	"res://cards_gen/7-Colored_Spears_Option__Skill_Curio.tscn",
	"res://cards_gen/7-Colored_Strings_.tscn",
	"res://cards_gen/Amber_Siren_Gear__Doll.tscn",
	"res://cards_gen/A_K_A__Manto_Sin__Doll.tscn",
	"res://cards_gen/Bookie_Toki_Wing__Doll.tscn",
	"res://cards_gen/Brain_Sign_[Brain_Fingerprint].tscn",
	"res://cards_gen/Brilliance_[Rainbow_Brilliance_Palm].tscn",
	"res://cards_gen/Catfish_of_Ten_Fathoms_Surf__Doll.tscn",
	"res://cards_gen/Curious_Salesman_Sin__Doll.tscn",
	"res://cards_gen/Dark_Puppeteer_Hex__Doll.tscn",
	"res://cards_gen/Diamond_Snowball_Gear__Doll.tscn",
	"res://cards_gen/Donation_Box_Skill_Curio.tscn",
	"res://cards_gen/Dragon_Star_Cannon_Ability__Trick_Curio.tscn",
	"res://cards_gen/Dragon_Star_Dragora_Flora__Doll.tscn",
	"res://cards_gen/Dragon_Star_Dreamer_Fighter__Doll.tscn",
	"res://cards_gen/Dragon_Star_Fairy_Maid_Prayer__Doll.tscn",
	"res://cards_gen/Dragon_Star_Gatekeeper_Fighter__Doll.tscn",
	"res://cards_gen/Dragon_Star_Gate_.tscn",
	"res://cards_gen/Dragon_Star_Shoot_Skill_Curio.tscn",
	"res://cards_gen/Dragon_Star_Skill_Curio.tscn",
	"res://cards_gen/Dragon_Star_Spiral_Ability__Trick_Curio.tscn",
	"res://cards_gen/Dragon_Star_Stand_Ability__Skill_Curio.tscn",
	"res://cards_gen/Dream_Sign_[Duplex_Barrier].tscn",
	"res://cards_gen/Drunk_Sign_[Art_of_Oni_Binding].tscn",
	"res://cards_gen/Earthly_Miraculous_Maiden_Prayer__Doll.tscn",
	"res://cards_gen/Emerald_Flash_Gear__Doll.tscn",
	"res://cards_gen/Esoterica_[Grey_Thaumaturgy].tscn",
	"res://cards_gen/Esoterica_[Nine_Syllable_Stabs].tscn",
	"res://cards_gen/Falling_Starlight_Skill_Curio.tscn",
	"res://cards_gen/Fashion_Fairy,_Midnight_Tea_Prayer__Doll.tscn",
	"res://cards_gen/Final_Blaster_Blaze__Doll.tscn",
	"res://cards_gen/Flickering_Light[Fatal_Flash].tscn",
	"res://cards_gen/Flight_of_the_Three_Fairies_Ability__Trick_Curio.tscn",
	"res://cards_gen/Freeze_Sign_[Perfect_Freeze].tscn",
	"res://cards_gen/Gathering_Oni_[Ame-no-Tajikarao_Toss].tscn",
	"res://cards_gen/Grimoire_Keeper_Cutie_Hex__Doll.tscn",
	"res://cards_gen/Grimoire_Skill_Curio.tscn",
	"res://cards_gen/Gust_[Wind_God_Girl].tscn",
	"res://cards_gen/Hakurei_Ascension_Ability__Trick_Curio.tscn",
	"res://cards_gen/Hakurei_Elder_Serpent__Doll.tscn",
	"res://cards_gen/Hakurei_Gohei_Option__Skill_Curio.tscn",
	"res://cards_gen/Hakurei_Guardian_Stone__Doll.tscn",
	"res://cards_gen/Hakurei_Jewel_Stone__Doll.tscn",
	"res://cards_gen/Hakurei_Miko_Alter_Prayer__Doll.tscn",
	"res://cards_gen/Hakurei_Miko_Prayer__Doll.tscn",
	"res://cards_gen/Hakurei_Miko_Zero_Prayer__Doll.tscn",
	"res://cards_gen/Hakurei_Rift_Ability__Skill_Curio.tscn",
	"res://cards_gen/Hakurei_Shrine_.tscn",
	"res://cards_gen/Hakurei_Sponsor_Surf__Doll.tscn",
	"res://cards_gen/Hakurei_Tamatsukiri_Stone__Doll.tscn",
	"res://cards_gen/Hakurei_Trainee_Prayer__Doll.tscn",
	"res://cards_gen/Heart_Flower_[Camera-Shy_Rose].tscn",
	"res://cards_gen/Heavenly_Miraculous_Maiden_Prayer__Doll.tscn",
	"res://cards_gen/Hideout_of_the_Three_Fairies_.tscn",
	"res://cards_gen/Ibuki_Gourd_Skill_Curio.tscn",
	"res://cards_gen/Ice_Cube_[Great_Crusher].tscn",
	"res://cards_gen/Ice_Sign_[Icicle_Fall].tscn",
	"res://cards_gen/Illness_Recovery_Charm_Skill_Curio.tscn",
	"res://cards_gen/Jade_Sunflower_Gear__Doll.tscn",
	"res://cards_gen/Jet_Shadow_Gear__Doll.tscn",
	"res://cards_gen/Leap_of_Faith_Skill_Curio.tscn",
	"res://cards_gen/Left-Handed_Folding_Fan_Skill_Curio.tscn",
	"res://cards_gen/Light_of_the_Three_Fairies_Skill_Curio.tscn",
	"res://cards_gen/Love_Sign_[Master_Spark].tscn",
	"res://cards_gen/Magic_Potion_Skill_Curio.tscn",
	"res://cards_gen/Magic_Sign_[Artful_Sacrifice].tscn",
	"res://cards_gen/Magic_Sign_[Milky_Way].tscn",
	"res://cards_gen/Magic_Sign_[Stardust_Reverie].tscn",
	"res://cards_gen/Mind-Dread_Bird_Brain_Esper__Doll.tscn",
	"res://cards_gen/Mind-Dread_Cat_Scan_Esper__Doll.tscn",
	"res://cards_gen/Mind-Dread_Seer_Esper__Doll.tscn",
	"res://cards_gen/Miraculous_Fortune_Skill_Curio.tscn",
	"res://cards_gen/Miraculous_Frog_Surf__Doll.tscn",
	"res://cards_gen/Miraculous_Gohei_Skill_Curio.tscn",
	"res://cards_gen/Miraculous_Machine_Gear__Doll.tscn",
	"res://cards_gen/Miraculous_Maiden_Alter_Prayer__Doll.tscn",
	"res://cards_gen/Miraculous_Maiden_Prayer__Doll.tscn",
	"res://cards_gen/Miraculous_Monkey_Beast__Doll.tscn",
	"res://cards_gen/Miraculous_Snake_Serpent__Doll.tscn",
	"res://cards_gen/Miraculous_Sprout_Prayer__Doll.tscn",
	"res://cards_gen/Miraculous_Vixen_Beast__Doll.tscn",
	"res://cards_gen/Miraculous_Wind_Skill_Curio.tscn",
	"res://cards_gen/Miraculous__Sense_Ability__Trick_Curio.tscn",
	"res://cards_gen/Moonlight_of_the_Three_Fairies_Prayer__Doll.tscn",
	"res://cards_gen/Moonstone_Whisper_Gear__Doll.tscn",
	"res://cards_gen/Moon_Sign_[Lunatic_Rain].tscn",
	"res://cards_gen/Moon_Sign_[Silent_Selene].tscn",
	"res://cards_gen/Moshi_Moshi_Mary-San_Nether__Doll.tscn",
	"res://cards_gen/Night_Parade_Gathering_Skill_Curio.tscn",
	"res://cards_gen/Night_Parade_Hanabi_Skill_Curio.tscn",
	"res://cards_gen/Night_Parade_Juggler_.tscn",
	"res://cards_gen/Night_Parade_March_Sin__Doll.tscn",
	"res://cards_gen/Night_Parade_Oni_Palooza_Sin__Doll.tscn",
	"res://cards_gen/Night_Parade_Roller_Sin__Doll.tscn",
	"res://cards_gen/Night_Parade_Toast_Skill_Curio.tscn",
	"res://cards_gen/Oni_Crasher_Fighter__Doll.tscn",
	"res://cards_gen/Oni_Sign_[Missing_Power].tscn",
	"res://cards_gen/Ordinary_Apprentice_Hex__Doll.tscn",
	"res://cards_gen/Ordinary_Brewing_Skill_Curio.tscn",
	"res://cards_gen/Ordinary_Broom_Option__Skill_Curio.tscn",
	"res://cards_gen/Ordinary_Fox_Beast__Doll.tscn",
	"res://cards_gen/Ordinary_Grimoire_Ability__Trick_Curio.tscn",
	"res://cards_gen/Ordinary_Magician_Alter_Hex__Doll.tscn",
	"res://cards_gen/Ordinary_Magician_Hex__Doll.tscn",
	"res://cards_gen/Ordinary_Master_Nether__Doll.tscn",
	"res://cards_gen/Ordinary_Mentor_Nether__Doll.tscn",
	"res://cards_gen/Ordinary_Missle_Gear__Doll.tscn",
	"res://cards_gen/Ordinary_Pet_Serpent__Doll.tscn",
	"res://cards_gen/Ordinary_Power_Ability__Trick_Curio.tscn",
	"res://cards_gen/Ordinary_Suspect_Hex__Doll.tscn",
	"res://cards_gen/Puppeteer_Sign[Manipulate_Puppet].tscn",
	"res://cards_gen/Quickshot_Avid_Reader_Beast__Doll.tscn",
	"res://cards_gen/Quickshot_Breaking_News_Ability__Trick_Curio.tscn",
	"res://cards_gen/Quickshot_Crow-respondant_Wing__Doll.tscn",
	"res://cards_gen/Quickshot_Free_Press_Wing__Doll.tscn",
	"res://cards_gen/Quickshot_Here's_The_Kicker_Skill_Curio.tscn",
	"res://cards_gen/Quickshot_Newsboy_Wing__Doll.tscn",
	"res://cards_gen/Quickshot_Off-The-Presses_Skill_Curio.tscn",
	"res://cards_gen/Quickshot_Paparazzi_Wing__Doll.tscn",
	"res://cards_gen/Quickshot_Snap-a-Scoop_Skill_Curio.tscn",
	"res://cards_gen/Quickshot_Tengu_Reporter_Wing__Doll.tscn",
	"res://cards_gen/Quickshot_Watchdog_Beast__Doll.tscn",
	"res://cards_gen/Rainbow_Sign_[Colorful_Rainbow_Wind_Chime].tscn",
	"res://cards_gen/Recollection_[Terrifying_Hypnotism].tscn",
	"res://cards_gen/Red_Eyes_[Lunatic_Blast].tscn",
	"res://cards_gen/Ruby_Crown_Gear__Doll.tscn",
	"res://cards_gen/RULES_Declaring Attacks.tscn",
	"res://cards_gen/RULES_EX cards.tscn",
	"res://cards_gen/RULES_How Battle Works.tscn",
	"res://cards_gen/RULES_How to Read Effects.tscn",
	"res://cards_gen/RULES_Quick Reference.tscn",
	"res://cards_gen/Sacrificial_Doll_Gear__Doll.tscn",
	"res://cards_gen/Sapphire_Star_Gear__Doll.tscn",
	"res://cards_gen/Sea_Opening_[The_Day_the_Sea_Split].tscn",
	"res://cards_gen/Shining_Ordinary_Magician_Hex__Doll.tscn",
	"res://cards_gen/Shining_Sunlight_Skill_Curio.tscn",
	"res://cards_gen/Silent_Moonlight_Skill_Curio.tscn",
	"res://cards_gen/Simple_Plan_Skill_Curio.tscn",
	"res://cards_gen/Spell_Breaking_Drug_Skill_Curio.tscn",
	"res://cards_gen/Spiritual_Strike_Talisman_Ability__Trick_Curio.tscn",
	"res://cards_gen/Spirit_Sign_[Fantasy_Seal].tscn",
	"res://cards_gen/Spread_Sign_[Invisible_Full_Moon].tscn",
	"res://cards_gen/Starlight_of_the_Three_Fairies_Prayer__Doll.tscn",
	"res://cards_gen/Star_Sign_[Shooting_Sapphire].tscn",
	"res://cards_gen/Strike_Sign_[Dapeng_Fist].tscn",
	"res://cards_gen/Sunlight_of_the_Three_Fairies_Prayer__Doll.tscn",
	"res://cards_gen/Sunstone_Flare_Gear__Doll.tscn",
	"res://cards_gen/Team_Tech_[Fairy_Overdrive].tscn",
	"res://cards_gen/Tempermental_Teapot,_Chayou_Blaze__Doll.tscn",
	"res://cards_gen/Three_Fairies_of_Light_Prayer__Doll.tscn",
	"res://cards_gen/Three_Heavenly_Drops_Skill_Curio.tscn",
	"res://cards_gen/Tiny_Night_Parade_Sin__Doll.tscn",
	"res://cards_gen/Titaniam_Ally_Gear__Doll.tscn",
	"res://cards_gen/Titaniam_City_.tscn",
	"res://cards_gen/Titaniam_Roll_Call_Skill_Curio.tscn",
	"res://cards_gen/Treasure_Sign_[Yin-Yang_Orb].tscn",
	"res://cards_gen/Twilight_of_the_Three_Fairies_Prayer__Doll.tscn",
	"res://cards_gen/Vermilion_Hakurei_Miko_Prayer__Doll.tscn",
	"res://cards_gen/War_Sign_[Little_Legion].tscn",
	"res://cards_gen/Wave_Sign_[Mind_Shaker].tscn",
	"res://cards_gen/Wind_Sign_[Wind_of_the_Tengu_Path].tscn",
	"res://cards_gen/Wonder_Dog_Gear__Doll.tscn",
	"res://cards_gen/[Blazing_Star].tscn",
	"res://cards_gen/[Fantasy_Heaven].tscn",
	"res://cards_gen/[Illusionary_Dominance].tscn",
	"res://cards_gen/[Lunatic_Red_Eyes].tscn",
	"res://cards_gen/[Phantom_of_the_Grand_Guignol].tscn"
	]

var cards : Dictionary[int, Card] = {}
	
static var HZ : CardSlot
static var OZ : CardSlot
static var Hand : CardSlot
static var Deck : CardSlot
static var Preview
static var Hover

static var Hand_UI

static var Instance : CardManager

var SlotDict : Dictionary[int, CardSlot] = {}
var ignore_hpChange = 0

func RegisterSlot(slot : CardSlot):
	SlotDict[slot.ID] = slot

func _init() -> void:
	#Node.set_multiplayer_authority()
	Instance = self
	for card_rc in cards_rc :
			var rc : Resource = load(card_rc)
			var card : Card = rc.instantiate()
			cards[card.ID] = card
			
func _ready() -> void:
	HZ = $"P1/hz"
	OZ = $"P1/oz"
	Hand = $"P1/Hand"
	Deck = $"P1/deck"
	Preview = $Control/Preview
	Hover = $"Hover"
	Hand_UI = $Hand
	get_tree().set_multiplayer(MultiplayerAPI.create_default_interface())
	
	$Control/hp1.Tracker.text_set.connect(hp1_set)
	$Control/hp1.Tracker.text_changed.connect(hp1_set)
	$Control/hp2.Tracker.text_set.connect(hp2_set)
	$Control/hp2.Tracker.text_changed.connect(hp2_set)
	
	

func hp1_set():
	if ignore_hpChange:
		ignore_hpChange -= 1
		return
	SetHP.rpc(1, $Control/hp1.Tracker.text, true)
	
func hp2_set():
	if ignore_hpChange:
		ignore_hpChange -= 1
		return
	SetHP.rpc(0, $Control/hp2.Tracker.text, true)

@rpc("any_peer")
func SetHP(id, text, remote = false):
	print("hp")
	if remote :
		ignore_hpChange += 1
	if id == 0:
		$Control/hp1.Tracker.text = text
	else :
		$Control/hp2.Tracker.text = text

func GetSpells() -> Dictionary[int, Card]:
	var out : Dictionary[int, Card] = {}
	for id in cards:
		if id < 1000 :
			out[id] = cards[id]
	return out
	
func GetEx() -> Dictionary[int, Card]:
	var out : Dictionary[int, Card] = {}
	for id in cards:
		if id >= 1000 and id < 2000 :
			out[id] = cards[id]
	return out	
	
func GetDolls() -> Dictionary[int, Card]:
	var out : Dictionary[int, Card] = {}
	for id in cards:
		if id >= 2000 and id < 3000 :
			out[id] = cards[id]
	return out	

func AddCards(slot : CardSlot, new_cards : Array[Card]):
	for card in new_cards :
		AddCard(slot, card)

func AddCard(slot : CardSlot, new_card : Card, remote = false):
	slot.AddCard(new_card)
	new_card.Flip()
	if not remote :
		R_AddCard.rpc(-slot.ID, new_card.ID)

@rpc("any_peer")
func R_AddCard(slot_id : int, card_id : int):
	var card = cards[card_id].duplicate()
	AddCard(SlotDict[slot_id], card, true)


func Move(from : CardSlot, to : CardSlot, amount = 999, index = -1, remote = false):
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
	if not remote :
		R_Move.rpc(-from.ID, -to.ID, amount, index)
		
@rpc("any_peer")
func R_Move(slot_id_from : int, slot_id_to : int, amount : int, index : int):
	Move(SlotDict[slot_id_from], SlotDict[slot_id_to], amount, index, true)


func Flip(slot : CardSlot, index : int = -1, remote = false):
	if index != -1:
		slot.Cards[index].Flip()
	else:
		for card in slot.Cards :
			card.Flip()
	slot.Update()
	if not remote :
		R_Flip.rpc(-slot.ID, index)
		
@rpc("any_peer")
func R_Flip(slot_id : int, index : int):
	Flip(SlotDict[slot_id], index, true)


func Populate(slot : CardSlot):
	var pop = gen_pop
	if "sc" in slot.name :
		pop = spell_pop
	if slot.name == "ex":
		pop = ex_pop
	pop.PopFor(slot)
	pop.show()
	slot.Update()

func Shuffle(slot : CardSlot, pseed : int, remote = false):
	seed(pseed)
	slot.Cards.shuffle()
	slot.Update()
	if not remote :
		R_Shuffle.rpc(-slot.ID, pseed)

@rpc("any_peer")
func R_Shuffle(slot_id : int, pseed : int):
	Shuffle(SlotDict[slot_id], pseed, true)

func Search(slot):
	if len(slot.Cards) == 0:
		return
	search_menu.show()
	search_menu.Show(slot)
	
func Delete(slot, remote = false):
	for card in slot.Cards:
		card.queue_free()
	slot.Cards.clear()
	slot.Update()
	if not remote :
		R_Delete.rpc(-slot.ID)

@rpc("any_peer")
func R_Delete(slot_id : int):
	Delete(SlotDict[slot_id], true)

func Turn(slot : CardSlot, remote = false):
	for card in slot.Cards:
		card.Rotate()
	slot.Update()
	
	if not remote :
		R_Turn.rpc(-slot.ID)

@rpc("any_peer")
func R_Turn(slot_id : int):
	Turn(SlotDict[slot_id], true)
	
	
