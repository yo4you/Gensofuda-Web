@tool
extends EditorScript
const CARD = preload("res://card.tscn")

var spell_cards = [
	"res://cards/spell/Brilliance_[Rainbow_Brilliance_Palm]_[Amulet_Spell_Card].png",
	"res://cards/spell/Dream_Sign_[Duplex_Barrier]_[Amulet_Spell_Card].png",
	"res://cards/spell/Drunk_Sign_[Art_of_Oni_Binding]_[Amulet_Spell_Card].png",
	"res://cards/spell/Esoterica_[Grey_Thaumaturgy]_[Amulet_Spell_Card].png",
	"res://cards/spell/Esoterica_[Nine_Syllable_Stabs]_[Amulet_Spell_Card].png",
	"res://cards/spell/Flickering_Light[Fatal_Flash]_[-_Amulet_Spell_Card_=].png",
	"res://cards/spell/Freeze_Sign_[Perfect_Freeze]_[Amulet_Spell_Card].png",
	"res://cards/spell/Gather_Oni_[Throwing_Atlas]_[Amulet_Spell_Card].png",
	"res://cards/spell/Ice_Cube_[Great_Crusher]_[Amulet_Spell_Card].png",
	"res://cards/spell/Ice_Sign_[Icicle_Fall]_[Amulet_Spell_Card].png",
	"res://cards/spell/Love_Sign_[Master_Spark]_[-_Amulet_Spell_Card].png",
	"res://cards/spell/Magic_Sign_[Artful_Sacrifice]_[].png",
	"res://cards/spell/Magic_Sign_[Milky_Way]_[Amulet_Spell_Card].png",
	"res://cards/spell/Magic_Sign_[Stardust_Reverie]_[Amulet_Spell_Card].png",
	"res://cards/spell/Moon_Sign_[Lunatic_Rain]_[Amulet_Spell_Card].png",
	"res://cards/spell/Moon_Sign_[Silent_Selene]_[Amulet_Spell_Card].png",
	"res://cards/spell/Oni_Sign_[Missing_Power]_[Amulet_Spell_Card].png",
	"res://cards/spell/Puppeteer_Sign[Manipulate_Puppet]_[Amulet_Spell_Card].png",
	"res://cards/spell/Rainbow_Sign_[Colorful_Rainbow_Wind_Chime]_[Amulet_Spell_Card].png",
	"res://cards/spell/Red_Eyes_[Lunatic_Blast]_[Amulet_Spell_Card].png",
	"res://cards/spell/Sea_Opening_[The_Day_the_Sea_Split]_[Amulet_Spell_Card].png",
	"res://cards/spell/Spirit_Sign_[Fantasy_Seal]_[Amulet_Spell_Card].png",
	"res://cards/spell/Spread_Sign_[Invisible_Full_Moon]_[Amulet_Spell_Card].png",
	"res://cards/spell/Star_Sign_[Shooting_Sapphire]_[Amulet_Spell_Card].png",
	"res://cards/spell/Strike_Sign_[Dapeng_Fist]_[Amulet_Spell_Card_=].png",
	"res://cards/spell/Team_Tech_[Fairy_Overdrive]_[Amulet_Spell_Card].png",
	"res://cards/spell/Treasure_Sign_[Yin-Yang_Orb]_ol_[Amulet_Spell_Card].png",
	"res://cards/spell/War_Sign_[Little_Legion]_[Amulet_Spell_Card].png",
	"res://cards/spell/Wave_Sign_[Mind_Shaker]_[Amulet_Spell_Card].png",
	"res://cards/spell/[Blazing_Star]_[Last_Word_Spell_Card].png",
	"res://cards/spell/[Fantasy_Heaven]_[Last_Word_Spell_Card].png",
	"res://cards/spell/[Lunatic_Red_Eyes]_[Last_Word_Spell_Card].png",
	"res://cards/spell/[Phantom_of_the_Grand_Guignol]_[Last_Word_Spell_Card].png",
	]
var ex_cards = [
	"res://cards/ex/7-Colored_Prodigy_[Hex_Doll_‘].png",
	"res://cards/ex/7-Colored_Puppet_Goliath_[Gear_Doll].png",
	"res://cards/ex/7-Colored_Puppeteer_Alter_[Hex_Doll].png",
	"res://cards/ex/7-Colored_Puppeteer_[Hex_Doll].png",
	"res://cards/ex/AKA_Manto_[Sin_Doll].png",
	"res://cards/ex/Bookie_Toki_[Wing_Doll_“].png",
	"res://cards/ex/Catfish_of_Ten_Fathoms_[Surf_Doll_Pow_2500].png",
	"res://cards/ex/Curious_Salesman_[Sin_Doll].png",
	"res://cards/ex/Dragon_Star_Gate_[Border_Skill_Curio].png",
	"res://cards/ex/Earthly_Miraculous_Maiden_[Prayer_Doll].png",
	"res://cards/ex/Final_Blaster_[Blaze_Doll].png",
	"res://cards/ex/Hakurei_Miko_Alter_[Prayer_Doll].png",
	"res://cards/ex/Hakurei_Miko_Zero_[Prayer_Doll].png",
	"res://cards/ex/Hakurei_Miko_[Prayer_Doll].png",
	"res://cards/ex/Hakurei_Tamatsukiri_[Stone_Doll].png",
	"res://cards/ex/Heavenly_Miraculous_Maiden_[Prayer_Doll].png",
	"res://cards/ex/Light_of_the_Three_Fairies_[Ability_Skill_Curio].png",
	"res://cards/ex/Miraculous_Machine_[Gear_Doll].png",
	"res://cards/ex/Miraculous_Maiden_Alter_[Prayer_Doll].png",
	"res://cards/ex/Miraculous_Maiden_[Prayer_Doll].png",
	"res://cards/ex/Oni_Crasher_[Fighter_Doll].png",
	"res://cards/ex/Oni_Palooza_[Sin_Doll_—_“].png",
	"res://cards/ex/Ordinary_Broom_[Option_Skill_Curio”].png",
	"res://cards/ex/Ordinary_Magician_Alter_[Hex_Doll].png",
	"res://cards/ex/Ordinary_Magician_[Hex_Doll].png",
	"res://cards/ex/Ordinary_Master_[Nether_Doll].png",
	"res://cards/ex/Ordinary_Suspect_[Hex_Doll].png",
	"res://cards/ex/Shining_Ordinary_Magician_[Hex_Doll].png",
	"res://cards/ex/Tempermental_Teapot,_Chayou_[-_Blaze_Doll].png",
	"res://cards/ex/Three_Fairies_of_Light_[Prayer_Doll].png",
	"res://cards/ex/Titaniam_Ally_[Gear_Doll].png",
	"res://cards/ex/Twilight_of_the_Three_Fairies_[Prayer_Doll].png",
	"res://cards/ex/Vermilion_Hakurei_Miko_[Prayer_Doll].png",
	"res://cards/ex/Wonder_Dog_[Gear_Doll_-].png"
	]	
var base_cards = [
	"res://cards/dolls/7-Colored_Grimoire_[Skill_Curio].png",
	"res://cards/dolls/7-Colored_Phalanx_[Ability_Skill_Curio].png",
	"res://cards/dolls/7-Colored_Puppet_BLK_[Gear_Doll].png",
	"res://cards/dolls/7-Colored_Puppet_BLU_[Gear_Doll].png",
	"res://cards/dolls/7-Colored_Puppet_RED_[Gear_Doll].png",
	"res://cards/dolls/7-Colored_Saber_[Option_Skill_Curio].png",
	"res://cards/dolls/7-Colored_Shots_[Option_Skill_Curio.].png",
	"res://cards/dolls/7-Colored_Spears_[Option_Skill_Curio].png",
	"res://cards/dolls/7-Colored_Strings_[Border_Skill_Curio].png",
	"res://cards/dolls/Amber_Siren_[Gear_Doll].png",
	"res://cards/dolls/Diamond_Snowball_[Gear_Doll].png",
	"res://cards/dolls/Donation_Box_[Ability_Skill_Curio].png",
	"res://cards/dolls/Dragon_Star_Cannon_[Ability_Trick_Curio].png",
	"res://cards/dolls/Dragon_Star_Dragora_[Flora_Doll].png",
	"res://cards/dolls/Dragon_Star_Dreamer_[Fighter_Doll].png",
	"res://cards/dolls/Dragon_Star_Fairy_Maid_[Prayer_Doll].png",
	"res://cards/dolls/Dragon_Star_Gatekeeper_[Fighter_Doll].png",
	"res://cards/dolls/Dragon_Star_Shoot_[Ability_Skill_Curio].png",
	"res://cards/dolls/Dragon_Star_Spiral_[Ability_Trick_Curio].png",
	"res://cards/dolls/Dragon_Star_Stand_[Ability_Trick_Curio].png",
	"res://cards/dolls/Dragon_Star_[Ability_Skill_Curio].png",
	"res://cards/dolls/Emerald_Flash_[Gear_Doll].png",
	"res://cards/dolls/Every_Disease_[__Ability_Trick_Curio_—].png",
	"res://cards/dolls/Falling_Starlight_[Ability_Skill_Curio].png",
	"res://cards/dolls/Flight_of_the_Three_Fairies_[Ability_Trick_Curio].png",
	"res://cards/dolls/Grimoire_Keeper_Cutie_[Hex_Doll].png",
	"res://cards/dolls/Grimoire_[Ability_Skill_Curio].png",
	"res://cards/dolls/Hakurei_Ascension_[Ability_Trick_Curio].png",
	"res://cards/dolls/Hakurei_Elder_[Serpent_Doll].png",
	"res://cards/dolls/Hakurei_Gohei_[Option_Skill_Curio].png",
	"res://cards/dolls/Hakurei_Guardian_[Stone_Doll].png",
	"res://cards/dolls/Hakurei_Jewel_[Stone_Doll].png",
	"res://cards/dolls/Hakurei_Rift_[Ability_Skill_Curio].png",
	"res://cards/dolls/Hakurei_Shrine_[Border_Skill_Curio].png",
	"res://cards/dolls/Hakurei_Sponsor_[Surf_Doll].png",
	"res://cards/dolls/Hakurei_Trainee_[Prayer_Doll].png",
	"res://cards/dolls/Hideout_of_the_Three_Fairies_[io].png",
	"res://cards/dolls/Illness_Recovery_Charm_[Ability_Skill_Curio].png",
	"res://cards/dolls/Jade_Sunflower_[Gear_Doll].png",
	"res://cards/dolls/Jet_Shadow_[Gear_Doll].png",
	"res://cards/dolls/Leap_of_Faith_[Ability_Skill_Curio].png",
	"res://cards/dolls/Magic_Potion_[Ability_Skill_Curio].png",
	"res://cards/dolls/Miraculous_Fortune_[Ability].png",
	"res://cards/dolls/Miraculous_Frog_[Surf_Doll].png",
	"res://cards/dolls/Miraculous_Monkey_[Beast_Doll].png",
	"res://cards/dolls/Miraculous_Sense_[Ability_Trick_Curio].png",
	"res://cards/dolls/Miraculous_Snake_[Serpent_Doll].png",
	"res://cards/dolls/Miraculous_Sprout_[Prayer_Doll].png",
	"res://cards/dolls/Miraculous_Vixen_[Beast_Doll].png",
	"res://cards/dolls/Miraculous_Wind_[Ability_Skill_Curio].png",
	"res://cards/dolls/Moonlight_of_the_Three_Fairies_[Prayer_Doll].png",
	"res://cards/dolls/Moonstone_Whisper_[Gear_Doll].png",
	"res://cards/dolls/Ordinary_Apprentice_[Hex_Doll].png",
	"res://cards/dolls/Ordinary_Brewing_[].png",
	"res://cards/dolls/Ordinary_Fox_[Beast_Doll].png",
	"res://cards/dolls/Ordinary_Grimoire_[].png",
	"res://cards/dolls/Ordinary_Mentor_[Nether_Doll].png",
	"res://cards/dolls/Ordinary_Missle_[Gear_Doll].png",
	"res://cards/dolls/Ordinary_Pet_[Serpent_Doll].png",
	"res://cards/dolls/Ordinary_Power_[Ability_Trick_Curio].png",
	"res://cards/dolls/Ruby_Crown_[Gear_Doll].png",
	"res://cards/dolls/Sacrificial_Doll_[Gear_Doll].png",
	"res://cards/dolls/Sapphire_Star_[Gear_Doll].png",
	"res://cards/dolls/Shining_Sunlight_[].png",
	"res://cards/dolls/Silent_Moonlight_[Ability_Skill_Curio].png",
	"res://cards/dolls/Simple_Plan_[Ability_Skill_Curio].png",
	"res://cards/dolls/Spell_Breaking_Drug_[Ability_Skill_Curio].png",
	"res://cards/dolls/Spiritual_Strike_Talisman_[Ability_Trick_Curio].png",
	"res://cards/dolls/Starlight_of_the_Three_Fairies_[Prayer_Doll].png",
	"res://cards/dolls/Sunlight_of_the_Three_Fairies_[Prayer_Doll].png",
	"res://cards/dolls/Sunstone_Flare_[Gear_Doll].png",
	"res://cards/dolls/Three_Heavenly_Drops_[Ability_Skill_Curio].png",
	"res://cards/dolls/Titaniam_City_[Border_Skill_Curio].png",
	"res://cards/dolls/Titaniam_Commander_Sakura_[Gear_Doll].png",
	"res://cards/dolls/Titaniam_Engineer_Chrysalis_[Gear_Doll].png",
	"res://cards/dolls/Titaniam_Roll_Call_[Ability_Skill_Curio].png",
	"res://cards/dolls/Topaz_Photon[Gear_Doll].png"
	]

func AddtoScene(card, id, category):
	var node : Card = CARD.instantiate()
	
	node.texture = load(card)
	node.name = card.get_slice("/",4).get_slice(".",0)
	node.set("ID", id)
	
	var scene = PackedScene.new()
	var result = scene.pack(node)
	if result == OK:
		var error = ResourceSaver.save(scene, "res://cards_gen/%s/%s.tscn" %[category,node.name])  # Or "user://..."
		if error != OK:
			push_error("An error occurred while saving the scene to disk.")


func _run() -> void:
	var id = 0
	
	for card in spell_cards :
		id += 1
		AddtoScene(card, id, "spell")
	id += 1000
	for card in ex_cards :
		id += 1
		AddtoScene(card, id, "ex")
	id += 1000
	for card in base_cards :
		id += 1
		AddtoScene(card, id, "base")
