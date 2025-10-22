extends CharacterBody2D


const SPEED = 10.0
const JUMP_VELOCITY = -100.0


func _physics_process(delta: float) -> void:
	if is_on_floor():
		$AnimatedSprite2D.play("run")
	else:
		$AnimatedSprite2D.play("jump")

	move_and_slide()
