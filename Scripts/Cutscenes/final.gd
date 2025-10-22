extends Node2D

func _ready() -> void:
	for node in get_tree().get_nodes_in_group("HUD"):
		node.hide()



func _process(delta: float) -> void:
	pass

func etapa2():
	get_tree().change_scene_to_file("res://Scenes/Etapas/Previa/previa_etapa_2.tscn")
