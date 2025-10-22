extends Control

@onready var click_player = $Click

func _ready() -> void:
	for node in get_tree().get_nodes_in_group("HUD"):
		node.hide()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	if click_player:
		click_player.play()
		$Click.finished.connect(_on_sound_finished)
	else:
		get_tree().change_scene_to_file("res://Scenes/Pantallas/menu.tscn")


func _on_button_mouse_entered() -> void:
	$Hover.play()



func _on_sound_finished():
	get_tree().change_scene_to_file("res://Scenes/Pantallas/menu.tscn")


func _on_boton_etapa_1_mouse_entered() -> void:
	$Hover.play()


func _on_boton_etapa_1_pressed() -> void:
	if click_player:
		click_player.play()
		$Click.finished.connect(_on_sound_finished_etapa1)
	else:
		get_tree().change_scene_to_file("res://Scenes/Etapas/Etapa1.tscn")

func _on_sound_finished_etapa1():
	get_tree().change_scene_to_file("res://Scenes/Etapas/Etapa1.tscn")


func _on_boton_etapa_2_mouse_entered() -> void:
	$Hover.play()

func _on_boton_etapa_2_pressed() -> void:
	if click_player:
		click_player.play()
		$Click.finished.connect(_on_sound_finished_etapa2)
	else:
		get_tree().change_scene_to_file("res://Scenes/Etapas/Etapa2.tscn")

func _on_sound_finished_etapa2():
	get_tree().change_scene_to_file("res://Scenes/Etapas/Etapa2.tscn")


func _on_boton_etapa_3_mouse_entered() -> void:
	$Hover.play()

func _on_boton_etapa_3_pressed() -> void:
	if click_player:
		click_player.play()
		$Click.finished.connect(_on_sound_finished_etapa3)
	else:
		get_tree().change_scene_to_file("res://Scenes/Etapas/Etapa3.tscn")

func _on_sound_finished_etapa3():
	get_tree().change_scene_to_file("res://Scenes/Etapas/Etapa3.tscn")


func _on_boton_etapa_4_mouse_entered() -> void:
	$Hover.play()

func _on_boton_etapa_4_pressed() -> void:
	if click_player:
		click_player.play()
		$Click.finished.connect(_on_sound_finished_etapa4)
	else:
		get_tree().change_scene_to_file("res://Scenes/Etapas/Etapa4.tscn")

func _on_sound_finished_etapa4():
	get_tree().change_scene_to_file("res://Scenes/Etapas/Etapa4.tscn")


func _on_boton_etapa_5_mouse_entered() -> void:
	$Hover.play()

func _on_boton_etapa_5_pressed() -> void:
	if click_player:
		click_player.play()
		$Click.finished.connect(_on_sound_finished_etapa5)
	else:
		get_tree().change_scene_to_file("res://Scenes/Etapas/Etapa5.tscn")

func _on_sound_finished_etapa5():
	get_tree().change_scene_to_file("res://Scenes/Etapas/Etapa5.tscn")


func _on_boton_etapa_6_mouse_entered() -> void:
	$Hover.play()

func _on_boton_etapa_6_pressed() -> void:
	if click_player:
		click_player.play()
		$Click.finished.connect(_on_sound_finished_etapa6)
	else:
		get_tree().change_scene_to_file("res://Scenes/Etapas/Etapa6.tscn")

func _on_sound_finished_etapa6():
	get_tree().change_scene_to_file("res://Scenes/Etapas/Etapa6.tscn")
	

func _on_boton_etapa_7_mouse_entered() -> void:
	$Hover.play()

func _on_boton_etapa_7_pressed() -> void:
	if click_player:
		click_player.play()
		$Click.finished.connect(_on_sound_finished_etapa7)
	else:
		get_tree().change_scene_to_file("res://Scenes/Etapas/etapa_7.tscn")

func _on_sound_finished_etapa7():
	get_tree().change_scene_to_file("res://Scenes/Etapas/etapa_7.tscn")


func _on_boton_creditos_mouse_entered() -> void:
	$Hover.play()

func _on_boton_creditos_pressed() -> void:
	if click_player:
		click_player.play()
		$Click.finished.connect(_on_sound_finished_creditos)
	else:
		get_tree().change_scene_to_file("res://Scenes/Pantallas/creditos.tscn")

func _on_sound_finished_creditos():
	get_tree().change_scene_to_file("res://Scenes/Pantallas/creditos.tscn")
