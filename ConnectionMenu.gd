extends Node2D

@onready var label: Label =$Panel/Label  # Label to display session id
@onready var tube_client: TubeClient = $TubeClient # reference to tube client in scene tree



func _process(_delta: float) -> void:
	if not multiplayer.is_server():
		return

func _on_server_button_up() -> void:
	tube_client.create_session()
	label.text = tube_client.session_id
	
	
func _on_client_button_down(): # User press join session button
	tube_client.join_session($Panel/VBoxContainer/TextEdit.text)
