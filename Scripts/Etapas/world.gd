extends Node2D
@onready var ost = $Musica/AudioStreamPlayer2D

func _ready():
	for node in get_tree().get_nodes_in_group("Pausa"):
		node.set_process_input(true)
	for node in get_tree().get_nodes_in_group("HUD"):
		node.show()
	
	ost.play()
	var agua_node = get_node("Agua")
	for child in agua_node.get_children():
		if child is AnimatedSprite2D:
			child.play()
			


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
