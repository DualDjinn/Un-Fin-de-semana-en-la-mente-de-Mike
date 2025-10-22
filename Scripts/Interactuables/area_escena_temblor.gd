extends Area2D

@onready var escena = preload("res://Scenes/Cutscenes/cueva_temblor.tscn").instantiate()

func _on_body_entered(body: Node2D) -> void:
	$"../Musica/AudioStreamPlayer2D".stop()
