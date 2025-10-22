extends CharacterBody2D


const SPEED = -300.0


func _ready() -> void:
	velocity.x = SPEED
	$AnimatedSprite2D.play("fly")

func _physics_process(delta: float) -> void:
	
	if is_on_wall():
		if !$AnimatedSprite2D.flip_h:
			velocity.x = -SPEED
		else:
			velocity.x = SPEED
	
	if velocity.x < 0:
		$AnimatedSprite2D.flip_h = false
	elif velocity.x > 0:
		$AnimatedSprite2D.flip_h = true

	move_and_slide()
