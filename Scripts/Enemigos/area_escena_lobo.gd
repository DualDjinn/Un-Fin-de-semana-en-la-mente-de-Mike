extends Area2D

@onready var escena = preload("res://Scenes/Cutscenes/encuentro_lobo.tscn").instantiate()

func _on_body_entered(body: Node2D) -> void:
	$"../../AudioStreamPlayer2D".stop()
	$AnimationPlayer.play("a_negro")


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if (anim_name == "a_negro"):
		#get_parent().add_child(escena)
		#escena.get_node("Path2D/PathFollow2D/CameraEscena").make_current()
		get_tree().change_scene_to_file("res://Scenes/Cutscenes/encuentro_lobo.tscn")
		$AnimationPlayer.play("a_transparente")
