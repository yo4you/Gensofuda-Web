extends Node2D


func _process(_delta: float) -> void:
	if not multiplayer.is_server():
		return
	
	
	





func _on_server_button_up() -> void:
	var peer = ENetMultiplayerPeer.new()
	peer.create_server(5555, 2)
	multiplayer.multiplayer_peer = peer
	

func _on_client_button_down() -> void:
	var peer = ENetMultiplayerPeer.new()
	peer.create_client($Panel/VBoxContainer/TextEdit.text, 5555)
	multiplayer.multiplayer_peer = peer

	get_tree().change_scene_to_file("res://main.tscn")
