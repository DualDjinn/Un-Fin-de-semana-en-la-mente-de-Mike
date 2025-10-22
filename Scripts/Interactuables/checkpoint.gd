extends Node2D
class_name Checkpoint

@export var spawnpoint = false

var time:float = 0.0
var activated = false

func activate():
	gameManagment.checkpoint_actual = self
	activated = true
	$AnimatedSprite2D.play("Activado")
	
func _ready() -> void:
	pass


func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.get_parent() is Player && !activate():
		activate()
