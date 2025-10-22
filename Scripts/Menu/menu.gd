extends Control

var Etapa1 = preload("res://Scenes/Etapas/Previa/previa_etapa_1.tscn")
@onready var click_player = $Click

var gameManager = GameManager

func _ready() -> void:
	gameManager.reset_score()
	for node in get_tree().get_nodes_in_group("HUD"):
		node.hide()
	for node in get_tree().get_nodes_in_group("Pausa"):
		node.set_process_input(false)

func _process(delta: float) -> void:
	pass


func _on_jugar_pressed() -> void:
	if click_player:
		click_player.play()
		$Click.finished.connect(_on_sound_finished_inicio)
	else:
		get_tree().change_scene_to_file("res://Scenes/Etapas/Previa/previa_etapa_1.tscn")

func _on_etapas_pressed() -> void:
	if click_player:
		click_player.play()
		$Click.finished.connect(_on_sound_finished_etapas)
	else:
		get_tree().change_scene_to_file("res://Scenes/Pantallas/menu_etapas.tscn")

func _on_tutorial_pressed() -> void:
	if click_player:
		click_player.play()
		$Click.finished.connect(_on_sound_finished_tutorial)
	else:
		get_tree().change_scene_to_file("res://Scenes/Etapas/etapa_tutorial.tscn")

func _on_salir_pressed() -> void:
	$Click.play()
	get_tree().quit()

func _on_jugar_mouse_entered() -> void:
	$Hover.play()

func _on_etapas_mouse_entered() -> void:
	$Hover.play()

func _on_salir_mouse_entered() -> void:
	$Hover.play()

func _on_tutorial_mouse_entered() -> void:
	$Hover.play()

func _on_sound_finished_inicio():
	get_tree().change_scene_to_file("res://Scenes/Etapas/Previa/previa_etapa_1.tscn")
	
func _on_sound_finished_etapas():
	get_tree().change_scene_to_file("res://Scenes/Pantallas/menu_etapas.tscn")

func _on_sound_finished_tutorial():
	get_tree().change_scene_to_file("res://Scenes/Etapas/etapa_tutorial.tscn")
