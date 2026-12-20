extends Sprite2D

var slot : CardSlot
var index = -1

func _process(_delta: float) -> void:
	position = get_global_mouse_position()

func Stop():
	slot = null	
	index = -1
	hide()
