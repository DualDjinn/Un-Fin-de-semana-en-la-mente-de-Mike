extends Node2D

func _ready() -> void:
	for node in get_tree().get_nodes_in_group("HUD"):
		node.hide()
	var cabin1_node = get_node("AnimationCabin")
	for child in cabin1_node.get_children():
		if child is AnimatedSprite2D:
			child.play() 
	
	var lluvia_node = get_node("Lluvia")
	for child in lluvia_node.get_children():
		if child is AnimatedSprite2D:
			child.play("Lluvia")


func _process(delta: float) -> void:
	pass

func etapa2():
	get_tree().change_scene_to_file("res://Scenes/Pantallas/creditos.tscn")
