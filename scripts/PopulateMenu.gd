extends Control

@onready var img_left = $"../Preview"
@onready var Preview = $"../Preview"

@export var isSpell : bool
@export var isEx : bool
@onready var item_list: ItemList = $ItemList
@onready var counter: Label = $HBoxContainer/count
@onready var search: LineEdit = $HBoxContainer/search


# we have a secondary itemlist that keeps track of indexes and stuff, it can't be the main one we show cause that one's filtered.
# todo, this is a mess, we fix it but not today
@onready var item_list_show: ItemList = $ItemListShow


var slot : CardSlot
var has_mouse
var collection_dict
var collection_arr = []
var selected_count = 0

var search_inex = {}

func _ready() -> void:
	item_list.icon_mode = item_list.ICON_MODE_TOP
	collection_dict = CardManager.Instance.GetDolls()
	if isSpell :
		collection_dict = CardManager.Instance.GetSpells()
	if isEx : 
		collection_dict = CardManager.Instance.GetEx()
			
	for spell in collection_dict :
		var card : Card = collection_dict[spell]
		collection_arr.append(collection_dict[spell])
		var i = item_list.add_item("0", card.texture, false)
		item_list.set_item_tooltip(i, card.name)
		search_inex[card.name] = i
	Filter("")
	
		
func PopFor(pslot : CardSlot):
	slot = pslot
	item_list.deselect_all()
	item_list_show.grab_focus()
	item_list_show.grab_click_focus()

func Close():
	search.clear()
	CardManager.Instance.Delete(slot)
	for i in range(item_list.item_count):
		var n = item_list.get_item_text(i).to_int()
		for j in range(n):
			var c = collection_arr[i].duplicate()
			CardManager.Instance.AddCard(slot,c)
			#CardManager.Instance.Flip(slot)
	hide()

func ToTxt() -> String:
	var outp : String = "{"
	for i in range(item_list.item_count):
		var n = item_list.get_item_text(i).to_int()
		for j in range(n):
			outp += '%04d,' % (collection_arr[i].ID)
	outp += "}"
	return outp

func _process(_delta: float) -> void:
	if not visible:
		return
	var posrel = (get_local_mouse_position() / size)
	if (max(posrel.x, posrel.y) > 1 or min(posrel.x, posrel.y) < 0) and Input.is_action_pressed("Click"):
		Close()
	if Input.is_action_pressed("Focus"):
		var hover_i = item_list_show.get_item_at_position(get_local_mouse_position())
		Preview.texture = item_list_show.get_item_icon(hover_i)
		Preview.show()
	else :
		Preview.hide()
 
func _on_item_list_item_clicked(index: int, _at_position: Vector2, mouse_button_index: int) -> void:
	var tt = item_list_show.get_item_tooltip(index)
	if not search_inex.has(tt):
		return
	var real_index = search_inex[tt]
	
	if (mouse_button_index == 1):
		AddToIndex(real_index, 1)
	if (mouse_button_index == 2):
		AddToIndex(real_index, -1)
	if isSpell and mouse_button_index == 1:
		Close()
		_on_clear_pressed()

func AddToIndex(index, delta):
	if item_list.get_item_text(index).to_int() + delta >= 0:
		item_list.set_item_text(index, str(item_list.get_item_text(index).to_int() + delta))
		Count(delta)
		Update()
		
func Update():
	Filter(search.text)

	
func Count(diff):
	selected_count += diff
	counter.text = "%02d CARDS " % selected_count 

func _on_close_button_up() -> void:
	Close()


func _on_copy_pressed() -> void:
	DisplayServer.clipboard_set(ToTxt())


func _on_clear_pressed() -> void:
	Count(-selected_count)
	for i in range(item_list.item_count):
		item_list.set_item_text(i, "0")
	Update()

func IDtoIndex(id) -> int :
	for i in len(collection_arr):
		if (collection_arr[i].ID == id) :
			return i
	return -1
	
func LoadFromString(text : String):
	if text[0] == "{" and text[-1] == "}":
		text = text.replace("{","").replace("}","")
		var ids = text.split(",")
		for id in ids :
			var index = IDtoIndex(id.to_int())
			if (index != -1) :
				AddToIndex(index, 1)
	Update()


func Filter(search_term):
	item_list_show.icon_mode = item_list.ICON_MODE_TOP
	item_list_show.clear()
	var fuzzy := FuzzySearch.new()
	fuzzy.filter_low_scores = true
	var hits = fuzzy.search_all(search_term, search_inex.keys())
	
	var hit_targets = []
	
	for hit in hits:
		hit_targets.append(hit.target)
		
	if len(hits) == 0 :
		hit_targets = search_inex.keys()
	
	for hit in hit_targets :
		var index = search_inex[hit]
		var icon = item_list.get_item_icon(index)
		var count = item_list.get_item_text(index)
		
		var show_i = item_list_show.add_item(str(count), icon, false)
		item_list_show.set_item_tooltip(show_i, hit)
	
func _on_paste_pressed() -> void:
	LoadFromString(DisplayServer.clipboard_get())
	

func _on_line_edit_text_changed(new_text: String) -> void:
	Filter(new_text)
	
