extends Node2D

@onready var pincho = $Pincho
var pincho_speed = 300.0

func _process(delta: float) -> void:
	var numero = randi_range(1,5)
	pincho.translate(Vector2.DOWN * (pincho_speed * delta) / numero)


func _on_punta_area_entered(area: Area2D) -> void:
	if area == pincho:
		pincho.global_position = $Sprite2D/Marker2D.global_position


func _on_pincho_area_entered(area: Area2D) -> void:
	if area.get_parent() is Player:
		area.get_parent().muerte()
