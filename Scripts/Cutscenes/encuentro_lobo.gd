extends Node2D

func _ready() -> void:
	for node in get_tree().get_nodes_in_group("HUD"):
		node.hide()
	var tree1_node = get_node("Arboles")
	for child in tree1_node.get_children():
		if child is AnimatedSprite2D:
			child.play() 


func _process(delta: float) -> void:
	pass

func etapa2():
	get_tree().change_scene_to_file("res://Scenes/Etapas/Previa/previa_etapa_2.tscn")
