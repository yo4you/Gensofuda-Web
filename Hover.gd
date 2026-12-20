extends Sprite2D

var slot : CardSlot

func _process(_delta: float) -> void:
	position = get_global_mouse_position()

func Stop():
	slot = null	
	hide()
