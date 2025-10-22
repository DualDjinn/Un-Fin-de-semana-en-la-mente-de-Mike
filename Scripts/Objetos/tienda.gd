extends StaticBody2D

@onready var label:Label = $Label

func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.get_parent() is Player:
		label.text = "Cuidado en esa direccion, 
					el cementerio es peligroso!!"
