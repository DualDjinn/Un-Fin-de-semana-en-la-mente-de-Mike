extends Area2D

@onready var animated_sprite = $AnimatedSprite2D  # Obtener referencia al AnimatedSprite2D

#func is_on_screen() -> bool:
	#var viewport = get_viewport()
	#var screen_rect = Rect2(Vector2.ZERO, viewport.size)
	#return screen_rect.has_point(global_position)

func _ready():
	animated_sprite.play("coin")

func _on_body_entered(body):
	if body.is_in_group("player"):
		GameManager.add_point()
		$AnimationPlayer.play("pickup")
