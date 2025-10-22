extends Node2D

@onready var piedras = preload("res://Scenes/Objetos/piedra.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timer_timeout() -> void:
	var stone = piedras.instantiate()
	stone.position = position
	get_parent().get_node("Piedra").add_child(stone)
