extends Button


func _on_pressed() -> void:
	if $Panel.visible:
		$Panel.hide()
	else:
		$Panel.show()
	get_viewport().gui_release_focus()
