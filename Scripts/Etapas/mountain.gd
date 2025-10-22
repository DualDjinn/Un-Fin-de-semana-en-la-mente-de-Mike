extends Node2D

func _ready() -> void:
	
	var firefly_node = get_node("Firefly")
	for child in firefly_node.get_children():
		if child is AnimatedSprite2D:
			child.play() 
	
	var tree1_node = get_node("Arboles")
	for child in tree1_node.get_children():
		if child is AnimatedSprite2D:
			child.play() 
	
	var tree2_node = get_node("Arboles2")
	for child in tree2_node.get_children():
		if child is AnimatedSprite2D:
			child.play() 
	
	var monedas_node = get_node("Monedas")
	for node in get_tree().get_nodes_in_group("HUD"):
		node.show()
	for node in get_tree().get_nodes_in_group("Pausa"):
		node.set_process_input(true)
		
	for child in monedas_node.get_children():
		if child is AnimatedSprite2D:
			child.play()
			
	pass

func _process(delta: float) -> void:
	pass

func _on_area_escena_lobo_body_entered(body: Node2D) -> void:
	pass # Replace with function body.
