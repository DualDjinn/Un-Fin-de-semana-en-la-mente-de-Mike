extends Area2D

func _on_body_entered(body):
	if body.is_in_group("player"):
		if body.liana == false:
			body.liana = true

func _on_body_exited(body):
	if body.is_in_group("player"):
		if body.liana == true:
			body.liana = false
