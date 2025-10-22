extends Control

var is_paused := false

var gameManager = GameManager

func _ready() -> void:
	
	process_mode = Node.PROCESS_MODE_ALWAYS
	$CanvasLayer.visible = false

	var resume_button = $CanvasLayer/MarginContainer/VBoxContainer/Resume
	var quit_button = $CanvasLayer/MarginContainer/VBoxContainer/Quit
	var reboot_button = $CanvasLayer/MarginContainer/VBoxContainer/Reboot 

	if resume_button and quit_button and reboot_button:
		resume_button.connect("pressed", Callable(self, "_on_resume_pressed"))
		quit_button.connect("pressed", Callable(self, "_on_quit_pressed"))
		reboot_button.connect("pressed", Callable(self, "_on_reboot_pressed"))
	else:
		print("Error: Buttons not found. Check node paths.")

func _input(event):
	if event.is_action_pressed("Pausa"):
		$Sonidos/Pause.play()
		toggle_pause()

func toggle_pause():
	$Sonidos/Unpause.play()
	is_paused = !is_paused
	get_tree().paused = is_paused 
	$CanvasLayer.visible = is_paused 

func _on_resume_pressed():
	$Sonidos/Unpause.play()
	toggle_pause()

func _on_quit_pressed():
	$Sonidos/Unpause.play()
	get_tree().change_scene_to_file("res://Scenes/Pantallas/menu.tscn")
	is_paused = !is_paused
	get_tree().paused = is_paused 
	$CanvasLayer.visible = is_paused 
	gameManager.reset_score()
	gameManager.vidas = 5
	gameManager.update_vida_label()

func _on_reboot_pressed():
	$Sonidos/Unpause.play()
	toggle_pause()
	gameManager.reset_score()
	get_tree().reload_current_scene()
