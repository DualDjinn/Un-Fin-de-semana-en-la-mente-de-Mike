extends Control

var gameManager = GameManager

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for node in get_tree().get_nodes_in_group("HUD"):
		node.hide()
	for node in get_tree().get_nodes_in_group("Pausa"):
		node.set_process_input(false)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$AnimationPlayer.play("Everybody")
	

func reiniciar():
	gameManager.reset_score()
	gameManager.vidas = 5
	gameManager.update_vida_label()
	get_tree().change_scene_to_file("res://Scenes/Pantallas/menu.tscn")
	
	
