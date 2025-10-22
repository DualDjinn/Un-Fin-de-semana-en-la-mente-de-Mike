extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for node in get_tree().get_nodes_in_group("HUD"):
		node.show()
	for node in get_tree().get_nodes_in_group("Pausa"):
		node.set_process_input(true)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
