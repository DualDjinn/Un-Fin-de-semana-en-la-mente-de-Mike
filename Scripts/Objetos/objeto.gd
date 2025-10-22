extends Node

@onready var objeto = preload("res://Escenas/Piedra.tscn")
@onready var spawn1 = $spawn1
@onready var spawn2 = $spawn2
@onready var spawn3 = $spawn3


func _on_timer_timeout() -> void:
	var piedraInstacia = objeto.instantiate()
	match randi_range(1,3):
		1:
			spawn1.add_child(piedraInstacia)
		2:
			spawn2.add_child(piedraInstacia)
		3:
			spawn3.add_child(piedraInstacia)
	
	spawn1.add_child(piedraInstacia)
