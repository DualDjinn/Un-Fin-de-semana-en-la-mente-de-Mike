extends Area2D

@export var open_animation_name = "default"

func _ready():
	connect("body_entered", Callable(self, "_on_body_entered"))

func _on_body_entered(body):
	if body.is_in_group("player"):
		$AnimatedSprite2D.play(open_animation_name)
		await $AnimatedSprite2D.frame_changed  
		while $AnimatedSprite2D.frame != 5:  
			await $AnimatedSprite2D.frame_changed
		$AnimatedSprite2D.stop()  
		$AnimatedSprite2D.frame = 5  
		await get_tree().create_timer(0.8).timeout  
		get_tree().change_scene_to_file("res://Scenes/Etapas/Previa/previa_etapa_4.tscn")
