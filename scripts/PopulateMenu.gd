extends ItemList

@onready var img_left = $"../Preview"
@onready var Preview = $"../Preview"

@export var isSpell : bool
@export var isEx : bool

@export var PrefabCard : PackedScene
var slot : CardSlot

var spell_cards = [
	"res://cards/spell/Brilliance [Rainbow Brilliance Palm] [Amulet Spell Card].png",
	"res://cards/spell/Dream Sign [Duplex Barrier] [Amulet Spell Card].png",
	"res://cards/spell/Drunk Sign [Art of Oni Binding] [Amulet Spell Card].png",
	"res://cards/spell/Esoterica [Grey Thaumaturgy] [Amulet Spell Card].png",
	"res://cards/spell/Esoterica [Nine Syllable Stabs] [Amulet Spell Card].png",
	"res://cards/spell/Flickering Light[Fatal Flash] [- Amulet Spell Card =].png",
	"res://cards/spell/Freeze Sign [Perfect Freeze] [Amulet Spell Card].png",
	"res://cards/spell/Gather Oni [Throwing Atlas] [Amulet Spell Card].png",
	"res://cards/spell/Ice Cube [Great Crusher] [Amulet Spell Card].png",
	"res://cards/spell/Ice Sign [Icicle Fall] [Amulet Spell Card].png",
	"res://cards/spell/Love Sign [Master Spark] [- Amulet Spell Card].png",
	"res://cards/spell/Magic Sign [Artful Sacrifice] [].png",
	"res://cards/spell/Magic Sign [Milky Way] [Amulet Spell Card].png",
	"res://cards/spell/Magic Sign [Stardust Reverie] [Amulet Spell Card].png",
	"res://cards/spell/Moon Sign [Lunatic Rain] [Amulet Spell Card].png",
	"res://cards/spell/Moon Sign [Silent Selene] [Amulet Spell Card].png",
	"res://cards/spell/Oni Sign [Missing Power] [Amulet Spell Card].png",
	"res://cards/spell/Puppeteer Sign[Manipulate Puppet] [Amulet Spell Card].png",
	"res://cards/spell/Rainbow Sign [Colorful Rainbow Wind Chime] [Amulet Spell Card].png",
	"res://cards/spell/Red Eyes [Lunatic Blast] [Amulet Spell Card].png",
	"res://cards/spell/Sea Opening [The Day the Sea Split] [Amulet Spell Card].png",
	"res://cards/spell/Spirit Sign [Fantasy Seal] [Amulet Spell Card].png",
	"res://cards/spell/Spread Sign [Invisible Full Moon] [Amulet Spell Card].png",
	"res://cards/spell/Star Sign [Shooting Sapphire] [Amulet Spell Card].png",
	"res://cards/spell/Strike Sign [Dapeng Fist] [Amulet Spell Card =].png",
	"res://cards/spell/Team Tech [Fairy Overdrive] [Amulet Spell Card].png",
	"res://cards/spell/Treasure Sign [Yin-Yang Orb] ol [Amulet Spell Card].png",
	"res://cards/spell/War Sign [Little Legion] [Amulet Spell Card].png",
	"res://cards/spell/Wave Sign [Mind Shaker] [Amulet Spell Card].png",
	"res://cards/spell/[Blazing Star] [Last Word Spell Card].png",
	"res://cards/spell/[Fantasy Heaven] [Last Word Spell Card].png",
	"res://cards/spell/[Lunatic Red Eyes] [Last Word Spell Card].png",
	"res://cards/spell/[Phantom of the Grand Guignol] [Last Word Spell Card].png",
	]
var ex_cards = [
	"res://cards/ex/7-Colored Prodigy [Hex Doll ‘].png",
	"res://cards/ex/7-Colored Puppet Goliath [Gear Doll].png",
	"res://cards/ex/7-Colored Puppeteer Alter [Hex Doll].png",
	"res://cards/ex/7-Colored Puppeteer [Hex Doll].png",
	"res://cards/ex/A.K.A. Manto [Sin Doll].png",
	"res://cards/ex/Bookie Toki [Wing Doll “].png",
	"res://cards/ex/Catfish of Ten Fathoms [Surf Doll Pow 2500].png",
	"res://cards/ex/Curious Salesman [Sin Doll].png",
	"res://cards/ex/Dragon Star Gate [Border Skill Curio].png",
	"res://cards/ex/Earthly Miraculous Maiden [Prayer Doll].png",
	"res://cards/ex/Final Blaster [Blaze Doll].png",
	"res://cards/ex/Hakurei Miko Alter [Prayer Doll].png",
	"res://cards/ex/Hakurei Miko Zero [Prayer Doll].png",
	"res://cards/ex/Hakurei Miko [Prayer Doll].png",
	"res://cards/ex/Hakurei Tamatsukiri [Stone Doll].png",
	"res://cards/ex/Heavenly Miraculous Maiden [Prayer Doll].png",
	"res://cards/ex/Light of the Three Fairies [Ability Skill Curio].png",
	"res://cards/ex/Miraculous Machine [Gear Doll].png",
	"res://cards/ex/Miraculous Maiden Alter [Prayer Doll].png",
	"res://cards/ex/Miraculous Maiden [Prayer Doll].png",
	"res://cards/ex/Oni Crasher [Fighter Doll].png",
	"res://cards/ex/Oni Palooza [Sin Doll — “].png",
	"res://cards/ex/Ordinary Broom [Option Skill Curio”].png",
	"res://cards/ex/Ordinary Magician Alter [Hex Doll].png",
	"res://cards/ex/Ordinary Magician [Hex Doll].png",
	"res://cards/ex/Ordinary Master [Nether Doll].png",
	"res://cards/ex/Ordinary Suspect [Hex Doll].png",
	"res://cards/ex/Shining Ordinary Magician [Hex Doll].png",
	"res://cards/ex/Tempermental Teapot, Chayou [- Blaze Doll].png",
	"res://cards/ex/Three Fairies of Light [Prayer Doll].png",
	"res://cards/ex/Titaniam Ally [Gear Doll].png",
	"res://cards/ex/Twilight of the Three Fairies [Prayer Doll].png",
	"res://cards/ex/Vermilion Hakurei Miko [Prayer Doll].png",
	"res://cards/ex/Wonder Dog [Gear Doll -].png"
	]	
var base_cards = [
	"res://cards/dolls/7-Colored Grimoire [Skill Curio].png",
	"res://cards/dolls/7-Colored Phalanx [Ability Skill Curio].png",
	"res://cards/dolls/7-Colored Puppet BLK [Gear Doll].png",
	"res://cards/dolls/7-Colored Puppet BLU [Gear Doll].png",
	"res://cards/dolls/7-Colored Puppet RED [Gear Doll].png",
	"res://cards/dolls/7-Colored Saber [Option Skill Curio].png",
	"res://cards/dolls/7-Colored Shots [Option Skill Curio.].png",
	"res://cards/dolls/7-Colored Spears [Option Skill Curio].png",
	"res://cards/dolls/7-Colored Strings [Border Skill Curio].png",
	"res://cards/dolls/Amber Siren [Gear Doll].png",
	"res://cards/dolls/Diamond Snowball [Gear Doll].png",
	"res://cards/dolls/Donation Box [Ability Skill Curio].png",
	"res://cards/dolls/Dragon Star Cannon [Ability Trick Curio].png",
	"res://cards/dolls/Dragon Star Dragora [Flora Doll].png",
	"res://cards/dolls/Dragon Star Dreamer [Fighter Doll].png",
	"res://cards/dolls/Dragon Star Fairy Maid [Prayer Doll].png",
	"res://cards/dolls/Dragon Star Gatekeeper [Fighter Doll].png",
	"res://cards/dolls/Dragon Star Shoot [Ability Skill Curio].png",
	"res://cards/dolls/Dragon Star Spiral [Ability Trick Curio].png",
	"res://cards/dolls/Dragon Star Stand [Ability Trick Curio].png",
	"res://cards/dolls/Dragon Star [Ability Skill Curio].png",
	"res://cards/dolls/Emerald Flash [Gear Doll].png",
	"res://cards/dolls/Every Disease [_ Ability Trick Curio —].png",
	"res://cards/dolls/Falling Starlight [Ability Skill Curio].png",
	"res://cards/dolls/Flight of the Three Fairies [Ability Trick Curio].png",
	"res://cards/dolls/Grimoire Keeper Cutie [Hex Doll].png",
	"res://cards/dolls/Grimoire [Ability Skill Curio].png",
	"res://cards/dolls/Hakurei Ascension [Ability Trick Curio].png",
	"res://cards/dolls/Hakurei Elder [Serpent Doll].png",
	"res://cards/dolls/Hakurei Gohei [Option Skill Curio].png",
	"res://cards/dolls/Hakurei Guardian [Stone Doll].png",
	"res://cards/dolls/Hakurei Jewel [Stone Doll].png",
	"res://cards/dolls/Hakurei Rift [Ability Skill Curio].png",
	"res://cards/dolls/Hakurei Shrine [Border Skill Curio].png",
	"res://cards/dolls/Hakurei Sponsor [Surf Doll].png",
	"res://cards/dolls/Hakurei Trainee [Prayer Doll].png",
	"res://cards/dolls/Hideout of the Three Fairies [io].png",
	"res://cards/dolls/Illness Recovery Charm [Ability Skill Curio].png",
	"res://cards/dolls/Jade Sunflower [Gear Doll].png",
	"res://cards/dolls/Jet Shadow [Gear Doll].png",
	"res://cards/dolls/Leap of Faith [Ability Skill Curio].png",
	"res://cards/dolls/Magic Potion [Ability Skill Curio].png",
	"res://cards/dolls/Miraculous Fortune [Ability].png",
	"res://cards/dolls/Miraculous Frog [Surf Doll].png",
	"res://cards/dolls/Miraculous Monkey [Beast Doll].png",
	"res://cards/dolls/Miraculous Sense [Ability Trick Curio].png",
	"res://cards/dolls/Miraculous Snake [Serpent Doll].png",
	"res://cards/dolls/Miraculous Sprout [Prayer Doll].png",
	"res://cards/dolls/Miraculous Vixen [Beast Doll].png",
	"res://cards/dolls/Miraculous Wind [Ability Skill Curio].png",
	"res://cards/dolls/Moonlight of the Three Fairies [Prayer Doll].png",
	"res://cards/dolls/Moonstone Whisper [Gear Doll].png",
	"res://cards/dolls/Ordinary Apprentice [Hex Doll].png",
	"res://cards/dolls/Ordinary Brewing [].png",
	"res://cards/dolls/Ordinary Fox [Beast Doll].png",
	"res://cards/dolls/Ordinary Grimoire [].png",
	"res://cards/dolls/Ordinary Mentor [Nether Doll].png",
	"res://cards/dolls/Ordinary Missle [Gear Doll].png",
	"res://cards/dolls/Ordinary Pet [Serpent Doll].png",
	"res://cards/dolls/Ordinary Power [Ability Trick Curio].png",
	"res://cards/dolls/Ruby Crown [Gear Doll].png",
	"res://cards/dolls/Sacrificial Doll [Gear Doll].png",
	"res://cards/dolls/Sapphire Star [Gear Doll].png",
	"res://cards/dolls/Shining Sunlight [].png",
	"res://cards/dolls/Silent Moonlight [Ability Skill Curio].png",
	"res://cards/dolls/Simple Plan [Ability Skill Curio].png",
	"res://cards/dolls/Spell Breaking Drug [Ability Skill Curio].png",
	"res://cards/dolls/Spiritual Strike Talisman [Ability Trick Curio].png",
	"res://cards/dolls/Starlight of the Three Fairies [Prayer Doll].png",
	"res://cards/dolls/Sunlight of the Three Fairies [Prayer Doll].png",
	"res://cards/dolls/Sunstone Flare [Gear Doll].png",
	"res://cards/dolls/Three Heavenly Drops [Ability Skill Curio].png",
	"res://cards/dolls/Titaniam City [Border Skill Curio].png",
	"res://cards/dolls/Titaniam Commander Sakura [Gear Doll].png",
	"res://cards/dolls/Titaniam Engineer Chrysalis [Gear Doll].png",
	"res://cards/dolls/Titaniam Roll Call [Ability Skill Curio].png",
	"res://cards/dolls/Topaz Photon [_ Gear Doll “].png"
	]

func _ready() -> void:
	icon_mode = ICON_MODE_TOP
	var collection = base_cards
	if isSpell :
		collection = spell_cards
	if isEx : 
		collection = ex_cards
			
	for spell in collection :
		var image = Image.new()
		image.load(ProjectSettings.globalize_path(spell))		
		var i = add_icon_item(ImageTexture.create_from_image(image))
		var txt = spell.get_slice("/",4).get_slice(".",0)
		set_item_tooltip(i, txt)

func _on_item_selected(index: int) -> void:
	var man : CardManager = get_tree().current_scene 
	var new_cards : Array[Card] = []
	
	var newcard : Card = PrefabCard.instantiate()
	newcard.set("texture", get_item_icon(index))
	new_cards.append(newcard)
	man.AddCard(slot, new_cards)
	Preview.hide()
	hide()

func PopFor(pslot : CardSlot):
	slot = pslot
	deselect_all()

func _on_item_clicked(index: int, _at_position: Vector2, mouse_button_index: int) -> void:
	if mouse_button_index == 2:
		Preview.show()
		Preview.texture = get_item_icon(index)

func _process(_delta: float) -> void:
	if not visible:
		return
	if Input.is_action_pressed("Focus"):
		var hover_i = get_item_at_position(get_viewport().get_mouse_position())
		print(get_item_tooltip(hover_i))
		Preview.show()
		#Preview.texture = Cards[-1] .texture
	else :
		Preview.hide()

func _on_gui_input(_event: InputEvent) -> void:
	pass 
