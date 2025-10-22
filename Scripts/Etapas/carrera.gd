extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var lago_node = get_node("Lago")
	for node in get_tree().get_nodes_in_group("Pausa"):
		node.set_process_input(true)
	for node in get_tree().get_nodes_in_group("HUD"):
		node.show()
	
	for child in lago_node.get_children():
		if child is AnimatedSprite2D:
			child.play()
			
	var cascada_node = get_node("Cascada")
	for child in cascada_node.get_children():
		if child is AnimatedSprite2D:
			child.play()
			
	var tienda_node = get_node("Tienda")
	for child in tienda_node.get_children():
		if child is AnimatedSprite2D:
			child.play()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
