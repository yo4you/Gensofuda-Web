class_name CardManager

extends Node2D

@onready var spell_pop = $Control/ItemListSC
@onready var ex_pop = $Control/ItemListEX
@onready var gen_pop = $Control/ItemList
@onready var search_menu: VBoxContainer = $Control/Search

var cards_rc = [
	"res://cards_gen/7-Colored_Grimoire_[Skill_Curio].tscn",
	"res://cards_gen/7-Colored_Phalanx_[Ability_Skill_Curio].tscn",
	"res://cards_gen/7-Colored_Prodigy_[Hex_Doll_‘].tscn",
	"res://cards_gen/7-Colored_Puppeteer_Alter_[Hex_Doll].tscn",
	"res://cards_gen/7-Colored_Puppeteer_[Hex_Doll].tscn",
	"res://cards_gen/7-Colored_Puppet_BLK_[Gear_Doll].tscn",
	"res://cards_gen/7-Colored_Puppet_BLU_[Gear_Doll].tscn",
	"res://cards_gen/7-Colored_Puppet_Goliath_[Gear_Doll].tscn",
	"res://cards_gen/7-Colored_Puppet_RED_[Gear_Doll].tscn",
	"res://cards_gen/7-Colored_Saber_[Option_Skill_Curio].tscn",
	"res://cards_gen/7-Colored_Shots_[Option_Skill_Curio.tscn",
	"res://cards_gen/7-Colored_Spears_[Option_Skill_Curio].tscn",
	"res://cards_gen/7-Colored_Strings_[Border_Skill_Curio].tscn",
	"res://cards_gen/AKA_Manto_[Sin_Doll].tscn",
	"res://cards_gen/Amber_Siren_[Gear_Doll].tscn",
	"res://cards_gen/Bookie_Toki_[Wing_Doll_“].tscn",
	"res://cards_gen/Brilliance_[Rainbow_Brilliance_Palm]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/Catfish_of_Ten_Fathoms_[Surf_Doll_Pow_2500].tscn",
	"res://cards_gen/Curious_Salesman_[Sin_Doll].tscn",
	"res://cards_gen/Diamond_Snowball_[Gear_Doll].tscn",
	"res://cards_gen/Donation_Box_[Ability_Skill_Curio].tscn",
	"res://cards_gen/Dragon_Star_Cannon_[Ability_Trick_Curio].tscn",
	"res://cards_gen/Dragon_Star_Dragora_[Flora_Doll].tscn",
	"res://cards_gen/Dragon_Star_Dreamer_[Fighter_Doll].tscn",
	"res://cards_gen/Dragon_Star_Fairy_Maid_[Prayer_Doll].tscn",
	"res://cards_gen/Dragon_Star_Gatekeeper_[Fighter_Doll].tscn",
	"res://cards_gen/Dragon_Star_Gate_[Border_Skill_Curio].tscn",
	"res://cards_gen/Dragon_Star_Shoot_[Ability_Skill_Curio].tscn",
	"res://cards_gen/Dragon_Star_Spiral_[Ability_Trick_Curio].tscn",
	"res://cards_gen/Dragon_Star_Stand_[Ability_Trick_Curio].tscn",
	"res://cards_gen/Dragon_Star_[Ability_Skill_Curio].tscn",
	"res://cards_gen/Dream_Sign_[Duplex_Barrier]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/Drunk_Sign_[Art_of_Oni_Binding]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/Earthly_Miraculous_Maiden_[Prayer_Doll].tscn",
	"res://cards_gen/Emerald_Flash_[Gear_Doll].tscn",
	"res://cards_gen/Esoterica_[Grey_Thaumaturgy]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/Esoterica_[Nine_Syllable_Stabs]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/Every_Disease_[__Ability_Trick_Curio_—].tscn",
	"res://cards_gen/Falling_Starlight_[Ability_Skill_Curio].tscn",
	"res://cards_gen/Final_Blaster_[Blaze_Doll].tscn",
	"res://cards_gen/Flickering_Light[Fatal_Flash]_[-_Amulet_Spell_Card_=].tscn",
	"res://cards_gen/Flight_of_the_Three_Fairies_[Ability_Trick_Curio].tscn",
	"res://cards_gen/Freeze_Sign_[Perfect_Freeze]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/Gather_Oni_[Throwing_Atlas]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/Grimoire_Keeper_Cutie_[Hex_Doll].tscn",
	"res://cards_gen/Grimoire_[Ability_Skill_Curio].tscn",
	"res://cards_gen/Hakurei_Ascension_[Ability_Trick_Curio].tscn",
	"res://cards_gen/Hakurei_Elder_[Serpent_Doll].tscn",
	"res://cards_gen/Hakurei_Gohei_[Option_Skill_Curio].tscn",
	"res://cards_gen/Hakurei_Guardian_[Stone_Doll].tscn",
	"res://cards_gen/Hakurei_Jewel_[Stone_Doll].tscn",
	"res://cards_gen/Hakurei_Miko_Alter_[Prayer_Doll].tscn",
	"res://cards_gen/Hakurei_Miko_Zero_[Prayer_Doll].tscn",
	"res://cards_gen/Hakurei_Miko_[Prayer_Doll].tscn",
	"res://cards_gen/Hakurei_Rift_[Ability_Skill_Curio].tscn",
	"res://cards_gen/Hakurei_Shrine_[Border_Skill_Curio].tscn",
	"res://cards_gen/Hakurei_Sponsor_[Surf_Doll].tscn",
	"res://cards_gen/Hakurei_Tamatsukiri_[Stone_Doll].tscn",
	"res://cards_gen/Hakurei_Trainee_[Prayer_Doll].tscn",
	"res://cards_gen/Heavenly_Miraculous_Maiden_[Prayer_Doll].tscn",
	"res://cards_gen/Hideout_of_the_Three_Fairies_[io].tscn",
	"res://cards_gen/Ice_Cube_[Great_Crusher]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/Ice_Sign_[Icicle_Fall]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/Illness_Recovery_Charm_[Ability_Skill_Curio].tscn",
	"res://cards_gen/Jade_Sunflower_[Gear_Doll].tscn",
	"res://cards_gen/Jet_Shadow_[Gear_Doll].tscn",
	"res://cards_gen/Leap_of_Faith_[Ability_Skill_Curio].tscn",
	"res://cards_gen/Light_of_the_Three_Fairies_[Ability_Skill_Curio].tscn",
	"res://cards_gen/Love_Sign_[Master_Spark]_[-_Amulet_Spell_Card].tscn",
	"res://cards_gen/Magic_Potion_[Ability_Skill_Curio].tscn",
	"res://cards_gen/Magic_Sign_[Artful_Sacrifice]_[].tscn",
	"res://cards_gen/Magic_Sign_[Milky_Way]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/Magic_Sign_[Stardust_Reverie]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/Miraculous_Fortune_[Ability].tscn",
	"res://cards_gen/Miraculous_Frog_[Surf_Doll].tscn",
	"res://cards_gen/Miraculous_Machine_[Gear_Doll].tscn",
	"res://cards_gen/Miraculous_Maiden_Alter_[Prayer_Doll].tscn",
	"res://cards_gen/Miraculous_Maiden_[Prayer_Doll].tscn",
	"res://cards_gen/Miraculous_Monkey_[Beast_Doll].tscn",
	"res://cards_gen/Miraculous_Sense_[Ability_Trick_Curio].tscn",
	"res://cards_gen/Miraculous_Snake_[Serpent_Doll].tscn",
	"res://cards_gen/Miraculous_Sprout_[Prayer_Doll].tscn",
	"res://cards_gen/Miraculous_Vixen_[Beast_Doll].tscn",
	"res://cards_gen/Miraculous_Wind_[Ability_Skill_Curio].tscn",
	"res://cards_gen/Moonlight_of_the_Three_Fairies_[Prayer_Doll].tscn",
	"res://cards_gen/Moonstone_Whisper_[Gear_Doll].tscn",
	"res://cards_gen/Moon_Sign_[Lunatic_Rain]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/Moon_Sign_[Silent_Selene]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/Oni_Crasher_[Fighter_Doll].tscn",
	"res://cards_gen/Oni_Palooza_[Sin_Doll_—_“].tscn",
	"res://cards_gen/Oni_Sign_[Missing_Power]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/Ordinary_Apprentice_[Hex_Doll].tscn",
	"res://cards_gen/Ordinary_Brewing_[].tscn",
	"res://cards_gen/Ordinary_Broom_[Option_Skill_Curio”].tscn",
	"res://cards_gen/Ordinary_Fox_[Beast_Doll].tscn",
	"res://cards_gen/Ordinary_Grimoire_[].tscn",
	"res://cards_gen/Ordinary_Magician_Alter_[Hex_Doll].tscn",
	"res://cards_gen/Ordinary_Magician_[Hex_Doll].tscn",
	"res://cards_gen/Ordinary_Master_[Nether_Doll].tscn",
	"res://cards_gen/Ordinary_Mentor_[Nether_Doll].tscn",
	"res://cards_gen/Ordinary_Missle_[Gear_Doll].tscn",
	"res://cards_gen/Ordinary_Pet_[Serpent_Doll].tscn",
	"res://cards_gen/Ordinary_Power_[Ability_Trick_Curio].tscn",
	"res://cards_gen/Ordinary_Suspect_[Hex_Doll].tscn",
	"res://cards_gen/Puppeteer_Sign[Manipulate_Puppet]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/Rainbow_Sign_[Colorful_Rainbow_Wind_Chime]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/Red_Eyes_[Lunatic_Blast]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/Ruby_Crown_[Gear_Doll].tscn",
	"res://cards_gen/Sacrificial_Doll_[Gear_Doll].tscn",
	"res://cards_gen/Sapphire_Star_[Gear_Doll].tscn",
	"res://cards_gen/Sea_Opening_[The_Day_the_Sea_Split]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/Shining_Ordinary_Magician_[Hex_Doll].tscn",
	"res://cards_gen/Shining_Sunlight_[].tscn",
	"res://cards_gen/Silent_Moonlight_[Ability_Skill_Curio].tscn",
	"res://cards_gen/Simple_Plan_[Ability_Skill_Curio].tscn",
	"res://cards_gen/Spell_Breaking_Drug_[Ability_Skill_Curio].tscn",
	"res://cards_gen/Spiritual_Strike_Talisman_[Ability_Trick_Curio].tscn",
	"res://cards_gen/Spirit_Sign_[Fantasy_Seal]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/Spread_Sign_[Invisible_Full_Moon]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/Starlight_of_the_Three_Fairies_[Prayer_Doll].tscn",
	"res://cards_gen/Star_Sign_[Shooting_Sapphire]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/Strike_Sign_[Dapeng_Fist]_[Amulet_Spell_Card_=].tscn",
	"res://cards_gen/Sunlight_of_the_Three_Fairies_[Prayer_Doll].tscn",
	"res://cards_gen/Sunstone_Flare_[Gear_Doll].tscn",
	"res://cards_gen/Team_Tech_[Fairy_Overdrive]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/Tempermental_Teapot,_Chayou_[-_Blaze_Doll].tscn",
	"res://cards_gen/Three_Fairies_of_Light_[Prayer_Doll].tscn",
	"res://cards_gen/Three_Heavenly_Drops_[Ability_Skill_Curio].tscn",
	"res://cards_gen/Titaniam_Ally_[Gear_Doll].tscn",
	"res://cards_gen/Titaniam_City_[Border_Skill_Curio].tscn",
	"res://cards_gen/Titaniam_Commander_Sakura_[Gear_Doll].tscn",
	"res://cards_gen/Titaniam_Engineer_Chrysalis_[Gear_Doll].tscn",
	"res://cards_gen/Titaniam_Roll_Call_[Ability_Skill_Curio].tscn",
	"res://cards_gen/Topaz_Photon[Gear_Doll].tscn",
	"res://cards_gen/Treasure_Sign_[Yin-Yang_Orb]_ol_[Amulet_Spell_Card].tscn",
	"res://cards_gen/Twilight_of_the_Three_Fairies_[Prayer_Doll].tscn",
	"res://cards_gen/Vermilion_Hakurei_Miko_[Prayer_Doll].tscn",
	"res://cards_gen/War_Sign_[Little_Legion]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/Wave_Sign_[Mind_Shaker]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/Wonder_Dog_[Gear_Doll_-].tscn",
	"res://cards_gen/[Blazing_Star]_[Last_Word_Spell_Card].tscn",
	"res://cards_gen/[Fantasy_Heaven]_[Last_Word_Spell_Card].tscn",
	"res://cards_gen/[Lunatic_Red_Eyes]_[Last_Word_Spell_Card].tscn",
	"res://cards_gen/[Phantom_of_the_Grand_Guignol]_[Last_Word_Spell_Card].tscn"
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
	
	
