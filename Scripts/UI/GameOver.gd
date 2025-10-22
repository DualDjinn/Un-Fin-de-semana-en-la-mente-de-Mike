extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for node in get_tree().get_nodes_in_group("HUD"):
		node.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_reintentar_button_pressed() -> void:
	$Option_Confirm.play()
	await get_tree().create_timer(1).timeout
	get_tree().change_scene_to_file("res://Scenes/Etapas/Previa/previa_etapa_1.tscn")


func _on_salir_button_pressed() -> void:
	$Option_Confirm.play()
	await get_tree().create_timer(1).timeout
	get_tree().change_scene_to_file("res://Scenes/Pantallas/menu.tscn")


func _on_reintentar_button_mouse_entered() -> void:
	$Select_Buttons.play()


func _on_salir_button_mouse_entered() -> void:
	$Select_Buttons.play()
