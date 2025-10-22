extends Node2D

@export var force = -500.0  # Fuerza que aplicará el trampolín hacia arriba

func _on_area_2d_area_entered(area):
	if area.get_parent().is_in_group("player"):
		var player = area.get_parent() as CharacterBody2D
		# Asigna la fuerza a la velocidad vertical del jugador
		player.velocity.y = force
