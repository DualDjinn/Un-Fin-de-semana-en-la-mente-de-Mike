extends Node
var checkpoint_actual : Checkpoint
var score = 0
var player: Player
var vidas = 5

func update_vida_label():
	$CanvasLayer/LabelVida.text = str(vidas)
	
func add_point():
	score += 1
	$CanvasLayer/Label.text = str(score)
	if score % 5 == 0:
		vidas += 1
		update_vida_label()

func reset_score():
	score = 0
	$CanvasLayer/Label.text = str(score)

func respawn_player():
	if checkpoint_actual != null:
		if player != null:
			player.position = checkpoint_actual.global_position


func player_died():
	vidas -= 1
	if vidas <= 0:
		reset_score()
		vidas += 5
		update_vida_label()
		get_tree().change_scene_to_file("res://Scenes/UI/GameOver.tscn")
	else:
		update_vida_label()
