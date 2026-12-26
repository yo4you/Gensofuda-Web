extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	
	pass


func _on_server_button_up() -> void:
	var peer = ENetMultiplayerPeer.new()
	peer.create_server(5555, 2)
	multiplayer.multiplayer_peer = peer
	

func _on_client_button_down() -> void:
	var peer = ENetMultiplayerPeer.new()
	peer.create_client($Panel/VBoxContainer/TextEdit.text, 5555)
	multiplayer.multiplayer_peer = peer

	get_tree().change_scene_to_file("res://main.tscn")
