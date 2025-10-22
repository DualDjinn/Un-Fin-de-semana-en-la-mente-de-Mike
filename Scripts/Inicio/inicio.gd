extends Control


func _ready():
	for node in get_tree().get_nodes_in_group("HUD"):
		node.hide()
	for node in get_tree().get_nodes_in_group("Pausa"):
		node.set_process_input(false)



func _on_video_stream_player_finished() -> void:
	get_tree().change_scene_to_file("res://Scenes/Pantallas/menu.tscn")
