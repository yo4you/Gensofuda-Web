extends VBoxContainer
@onready var Tracker : TextEdit = $tracker 

func _on__pressed_minusThousand() -> void:
	Tracker.text = str(Tracker.text.to_int() - 1000)

func _on__pressedThousand() -> void:
	Tracker.text = str(Tracker.text.to_int() + 1000)

func _on__pressedMinusHundred() -> void:
	Tracker.text = str(Tracker.text.to_int() - 100)

func _on__pressedHundred() -> void:
	Tracker.text = str(Tracker.text.to_int() + 100)


func _on_mouse_exited() -> void:
	get_viewport().gui_release_focus()


	
