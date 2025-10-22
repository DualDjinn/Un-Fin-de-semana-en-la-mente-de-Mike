extends Area2D


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		$AnimationPlayer.play("a_negro")


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if (anim_name == "a_negro"):
		$AnimationPlayer.play("a_transparente")
		get_tree().change_scene_to_file("res://Scenes/Etapas/Previa/previa_etapa_7.tscn")
