extends ItemList

@onready var img_left = $"../Preview"
@onready var Preview = $"../Preview"

@export var isSpell : bool
@export var isEx : bool

var slot : CardSlot
var spell_cards = [
	"res://cards_gen/spell/Brilliance_[Rainbow_Brilliance_Palm]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/spell/Dream_Sign_[Duplex_Barrier]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/spell/Drunk_Sign_[Art_of_Oni_Binding]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/spell/Esoterica_[Grey_Thaumaturgy]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/spell/Esoterica_[Nine_Syllable_Stabs]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/spell/Flickering_Light[Fatal_Flash]_[-_Amulet_Spell_Card_=].tscn",
	"res://cards_gen/spell/Freeze_Sign_[Perfect_Freeze]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/spell/Gather_Oni_[Throwing_Atlas]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/spell/Ice_Cube_[Great_Crusher]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/spell/Ice_Sign_[Icicle_Fall]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/spell/Love_Sign_[Master_Spark]_[-_Amulet_Spell_Card].tscn",
	"res://cards_gen/spell/Magic_Sign_[Artful_Sacrifice]_[].tscn",
	"res://cards_gen/spell/Magic_Sign_[Milky_Way]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/spell/Magic_Sign_[Stardust_Reverie]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/spell/Moon_Sign_[Lunatic_Rain]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/spell/Moon_Sign_[Silent_Selene]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/spell/Oni_Sign_[Missing_Power]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/spell/Puppeteer_Sign[Manipulate_Puppet]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/spell/Rainbow_Sign_[Colorful_Rainbow_Wind_Chime]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/spell/Red_Eyes_[Lunatic_Blast]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/spell/Sea_Opening_[The_Day_the_Sea_Split]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/spell/Spirit_Sign_[Fantasy_Seal]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/spell/Spread_Sign_[Invisible_Full_Moon]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/spell/Star_Sign_[Shooting_Sapphire]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/spell/Strike_Sign_[Dapeng_Fist]_[Amulet_Spell_Card_=].tscn",
	"res://cards_gen/spell/Team_Tech_[Fairy_Overdrive]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/spell/Treasure_Sign_[Yin-Yang_Orb]_ol_[Amulet_Spell_Card].tscn",
	"res://cards_gen/spell/War_Sign_[Little_Legion]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/spell/Wave_Sign_[Mind_Shaker]_[Amulet_Spell_Card].tscn",
	"res://cards_gen/spell/[Blazing_Star]_[Last_Word_Spell_Card].tscn",
	"res://cards_gen/spell/[Fantasy_Heaven]_[Last_Word_Spell_Card].tscn",
	"res://cards_gen/spell/[Lunatic_Red_Eyes]_[Last_Word_Spell_Card].tscn",
	"res://cards_gen/spell/[Phantom_of_the_Grand_Guignol]_[Last_Word_Spell_Card].tscn"
	]
var ex_cards = [
	"res://cards_gen/ex/7-Colored_Prodigy_[Hex_Doll_‘].tscn",
	"res://cards_gen/ex/7-Colored_Puppeteer_Alter_[Hex_Doll].tscn",
	"res://cards_gen/ex/7-Colored_Puppeteer_[Hex_Doll].tscn",
	"res://cards_gen/ex/7-Colored_Puppet_Goliath_[Gear_Doll].tscn",
	"res://cards_gen/ex/AKA_Manto_[Sin_Doll].tscn",
	"res://cards_gen/ex/Bookie_Toki_[Wing_Doll_“].tscn",
	"res://cards_gen/ex/Catfish_of_Ten_Fathoms_[Surf_Doll_Pow_2500].tscn",
	"res://cards_gen/ex/Curious_Salesman_[Sin_Doll].tscn",
	"res://cards_gen/ex/Dragon_Star_Gate_[Border_Skill_Curio].tscn",
	"res://cards_gen/ex/Earthly_Miraculous_Maiden_[Prayer_Doll].tscn",
	"res://cards_gen/ex/Final_Blaster_[Blaze_Doll].tscn",
	"res://cards_gen/ex/Hakurei_Miko_Alter_[Prayer_Doll].tscn",
	"res://cards_gen/ex/Hakurei_Miko_Zero_[Prayer_Doll].tscn",
	"res://cards_gen/ex/Hakurei_Miko_[Prayer_Doll].tscn",
	"res://cards_gen/ex/Hakurei_Tamatsukiri_[Stone_Doll].tscn",
	"res://cards_gen/ex/Heavenly_Miraculous_Maiden_[Prayer_Doll].tscn",
	"res://cards_gen/ex/Light_of_the_Three_Fairies_[Ability_Skill_Curio].tscn",
	"res://cards_gen/ex/Miraculous_Machine_[Gear_Doll].tscn",
	"res://cards_gen/ex/Miraculous_Maiden_Alter_[Prayer_Doll].tscn",
	"res://cards_gen/ex/Miraculous_Maiden_[Prayer_Doll].tscn",
	"res://cards_gen/ex/Oni_Crasher_[Fighter_Doll].tscn",
	"res://cards_gen/ex/Oni_Palooza_[Sin_Doll_—_“].tscn",
	"res://cards_gen/ex/Ordinary_Broom_[Option_Skill_Curio”].tscn",
	"res://cards_gen/ex/Ordinary_Magician_Alter_[Hex_Doll].tscn",
	"res://cards_gen/ex/Ordinary_Magician_[Hex_Doll].tscn",
	"res://cards_gen/ex/Ordinary_Master_[Nether_Doll].tscn",
	"res://cards_gen/ex/Ordinary_Suspect_[Hex_Doll].tscn",
	"res://cards_gen/ex/Shining_Ordinary_Magician_[Hex_Doll].tscn",
	"res://cards_gen/ex/Tempermental_Teapot,_Chayou_[-_Blaze_Doll].tscn",
	"res://cards_gen/ex/Three_Fairies_of_Light_[Prayer_Doll].tscn",
	"res://cards_gen/ex/Titaniam_Ally_[Gear_Doll].tscn",
	"res://cards_gen/ex/Twilight_of_the_Three_Fairies_[Prayer_Doll].tscn",
	"res://cards_gen/ex/Vermilion_Hakurei_Miko_[Prayer_Doll].tscn",
	"res://cards_gen/ex/Wonder_Dog_[Gear_Doll_-].tscn",
	
	]	
var base_cards = [
	"res://cards_gen/base/7-Colored_Grimoire_[Skill_Curio].tscn",
	"res://cards_gen/base/7-Colored_Phalanx_[Ability_Skill_Curio].tscn",
	"res://cards_gen/base/7-Colored_Puppet_BLK_[Gear_Doll].tscn",
	"res://cards_gen/base/7-Colored_Puppet_BLU_[Gear_Doll].tscn",
	"res://cards_gen/base/7-Colored_Puppet_RED_[Gear_Doll].tscn",
	"res://cards_gen/base/7-Colored_Saber_[Option_Skill_Curio].tscn",
	"res://cards_gen/base/7-Colored_Shots_[Option_Skill_Curio.tscn",
	"res://cards_gen/base/7-Colored_Spears_[Option_Skill_Curio].tscn",
	"res://cards_gen/base/7-Colored_Strings_[Border_Skill_Curio].tscn",
	"res://cards_gen/base/Amber_Siren_[Gear_Doll].tscn",
	"res://cards_gen/base/Diamond_Snowball_[Gear_Doll].tscn",
	"res://cards_gen/base/Donation_Box_[Ability_Skill_Curio].tscn",
	"res://cards_gen/base/Dragon_Star_Cannon_[Ability_Trick_Curio].tscn",
	"res://cards_gen/base/Dragon_Star_Dragora_[Flora_Doll].tscn",
	"res://cards_gen/base/Dragon_Star_Dreamer_[Fighter_Doll].tscn",
	"res://cards_gen/base/Dragon_Star_Fairy_Maid_[Prayer_Doll].tscn",
	"res://cards_gen/base/Dragon_Star_Gatekeeper_[Fighter_Doll].tscn",
	"res://cards_gen/base/Dragon_Star_Shoot_[Ability_Skill_Curio].tscn",
	"res://cards_gen/base/Dragon_Star_Spiral_[Ability_Trick_Curio].tscn",
	"res://cards_gen/base/Dragon_Star_Stand_[Ability_Trick_Curio].tscn",
	"res://cards_gen/base/Dragon_Star_[Ability_Skill_Curio].tscn",
	"res://cards_gen/base/Emerald_Flash_[Gear_Doll].tscn",
	"res://cards_gen/base/Every_Disease_[__Ability_Trick_Curio_—].tscn",
	"res://cards_gen/base/Falling_Starlight_[Ability_Skill_Curio].tscn",
	"res://cards_gen/base/Flight_of_the_Three_Fairies_[Ability_Trick_Curio].tscn",
	"res://cards_gen/base/Grimoire_Keeper_Cutie_[Hex_Doll].tscn",
	"res://cards_gen/base/Grimoire_[Ability_Skill_Curio].tscn",
	"res://cards_gen/base/Hakurei_Ascension_[Ability_Trick_Curio].tscn",
	"res://cards_gen/base/Hakurei_Elder_[Serpent_Doll].tscn",
	"res://cards_gen/base/Hakurei_Gohei_[Option_Skill_Curio].tscn",
	"res://cards_gen/base/Hakurei_Guardian_[Stone_Doll].tscn",
	"res://cards_gen/base/Hakurei_Jewel_[Stone_Doll].tscn",
	"res://cards_gen/base/Hakurei_Rift_[Ability_Skill_Curio].tscn",
	"res://cards_gen/base/Hakurei_Shrine_[Border_Skill_Curio].tscn",
	"res://cards_gen/base/Hakurei_Sponsor_[Surf_Doll].tscn",
	"res://cards_gen/base/Hakurei_Trainee_[Prayer_Doll].tscn",
	"res://cards_gen/base/Hideout_of_the_Three_Fairies_[io].tscn",
	"res://cards_gen/base/Illness_Recovery_Charm_[Ability_Skill_Curio].tscn",
	"res://cards_gen/base/Jade_Sunflower_[Gear_Doll].tscn",
	"res://cards_gen/base/Jet_Shadow_[Gear_Doll].tscn",
	"res://cards_gen/base/Leap_of_Faith_[Ability_Skill_Curio].tscn",
	"res://cards_gen/base/Magic_Potion_[Ability_Skill_Curio].tscn",
	"res://cards_gen/base/Miraculous_Fortune_[Ability].tscn",
	"res://cards_gen/base/Miraculous_Frog_[Surf_Doll].tscn",
	"res://cards_gen/base/Miraculous_Monkey_[Beast_Doll].tscn",
	"res://cards_gen/base/Miraculous_Sense_[Ability_Trick_Curio].tscn",
	"res://cards_gen/base/Miraculous_Snake_[Serpent_Doll].tscn",
	"res://cards_gen/base/Miraculous_Sprout_[Prayer_Doll].tscn",
	"res://cards_gen/base/Miraculous_Vixen_[Beast_Doll].tscn",
	"res://cards_gen/base/Miraculous_Wind_[Ability_Skill_Curio].tscn",
	"res://cards_gen/base/Moonlight_of_the_Three_Fairies_[Prayer_Doll].tscn",
	"res://cards_gen/base/Moonstone_Whisper_[Gear_Doll].tscn",
	"res://cards_gen/base/Ordinary_Apprentice_[Hex_Doll].tscn",
	"res://cards_gen/base/Ordinary_Brewing_[].tscn",
	"res://cards_gen/base/Ordinary_Fox_[Beast_Doll].tscn",
	"res://cards_gen/base/Ordinary_Grimoire_[].tscn",
	"res://cards_gen/base/Ordinary_Mentor_[Nether_Doll].tscn",
	"res://cards_gen/base/Ordinary_Missle_[Gear_Doll].tscn",
	"res://cards_gen/base/Ordinary_Pet_[Serpent_Doll].tscn",
	"res://cards_gen/base/Ordinary_Power_[Ability_Trick_Curio].tscn",
	"res://cards_gen/base/Ruby_Crown_[Gear_Doll].tscn",
	"res://cards_gen/base/Sacrificial_Doll_[Gear_Doll].tscn",
	"res://cards_gen/base/Sapphire_Star_[Gear_Doll].tscn",
	"res://cards_gen/base/Shining_Sunlight_[].tscn",
	"res://cards_gen/base/Silent_Moonlight_[Ability_Skill_Curio].tscn",
	"res://cards_gen/base/Simple_Plan_[Ability_Skill_Curio].tscn",
	"res://cards_gen/base/Spell_Breaking_Drug_[Ability_Skill_Curio].tscn",
	"res://cards_gen/base/Spiritual_Strike_Talisman_[Ability_Trick_Curio].tscn",
	"res://cards_gen/base/Starlight_of_the_Three_Fairies_[Prayer_Doll].tscn",
	"res://cards_gen/base/Sunlight_of_the_Three_Fairies_[Prayer_Doll].tscn",
	"res://cards_gen/base/Sunstone_Flare_[Gear_Doll].tscn",
	"res://cards_gen/base/Three_Heavenly_Drops_[Ability_Skill_Curio].tscn",
	"res://cards_gen/base/Titaniam_City_[Border_Skill_Curio].tscn",
	"res://cards_gen/base/Titaniam_Commander_Sakura_[Gear_Doll].tscn",
	"res://cards_gen/base/Titaniam_Engineer_Chrysalis_[Gear_Doll].tscn",
	"res://cards_gen/base/Titaniam_Roll_Call_[Ability_Skill_Curio].tscn",
	"res://cards_gen/base/Topaz_Photon[Gear_Doll].tscn",
	
	]
var collection

func _ready() -> void:
	icon_mode = ICON_MODE_TOP
	collection = base_cards
	if isSpell :
		collection = spell_cards
	if isEx : 
		collection = ex_cards
			
	for spell in collection :
		var card : Card = load(spell).instantiate()
		var i = add_icon_item(card.texture)
		set_item_tooltip(i, card.name)

func _on_item_selected(index: int) -> void:
	var man : CardManager = get_tree().current_scene 
	var new_cards : Array[Card] = []
	
	var newcard : Card = load(collection[index]).instantiate()
	#newcard.set("texture", get_item_icon(index))
	new_cards.append(newcard)
	man.AddCards(slot, new_cards)
	Preview.hide()
	hide()

func PopFor(pslot : CardSlot):
	slot = pslot
	deselect_all()

func _process(_delta: float) -> void:
	if not visible:
		return
	if Input.is_action_pressed("Focus"):
		var hover_i = get_item_at_position(get_local_mouse_position())
		Preview.texture = get_item_icon(hover_i)
		Preview.show()
	else :
		Preview.hide()

func _on_gui_input(_event: InputEvent) -> void:
	pass 
