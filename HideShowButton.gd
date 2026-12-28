extends Button

@onready var tube_inspector: EditorTubeClientPanel = $"../TubeInspector"

func _on_pressed() -> void:
	if tube_inspector.visible :
		tube_inspector.hide()
	else:
		tube_inspector.show()
	get_viewport().gui_release_focus()
