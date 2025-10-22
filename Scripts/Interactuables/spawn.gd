extends Node

@onready var objeto = preload("res://Escenas/Piedra.tscn")
@onready var spawn1 = $Spawn1


func _on_timer_timeout() -> void:
	var piedraInstacia = objeto.instantiate()
	spawn1.add_child(piedraInstacia)
