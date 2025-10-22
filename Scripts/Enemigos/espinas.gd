extends Area2D

func _ready() -> void:
	self.body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node) -> void:
	if body.is_in_group("player"):
		if body.has_method("play_death_animation"):
			body.play_death_animation()

		# Ajusta el tiempo según la duración de la animación
		if get_tree() != null:
			await get_tree().create_timer(1.4).timeout
			var castle_scene = get_tree().current_scene as Node
			if castle_scene.has_method("get_respawn_position"):
				body.global_position = castle_scene.get_respawn_position()

		# Revivir al jugador después de reposicionarlo
		if body.has_method("revive"):
			body.revive()
