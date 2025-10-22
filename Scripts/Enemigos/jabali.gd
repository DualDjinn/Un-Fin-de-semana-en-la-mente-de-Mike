extends CharacterBody2D


const SPEED = -200.0


func _ready() -> void:
	velocity.x = SPEED
	$AnimatedSprite2D.play("Run")


func suelo() -> bool:
	return $AnimatedSprite2D/piso.is_colliding()

func giroSuelo():
	if not suelo():
		if !$AnimatedSprite2D.flip_h:
			velocity.x = -SPEED
		else:
			velocity.x = SPEED
	
	if velocity.x < 0:
		$AnimatedSprite2D.flip_h = false
	elif velocity.x > 0:
		$AnimatedSprite2D.flip_h = true

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	if is_on_wall():
		if !$AnimatedSprite2D.flip_h:
			velocity.x = -SPEED
		else:
			velocity.x = SPEED
	
	if velocity.x < 0:
		$AnimatedSprite2D.flip_h = false
	elif velocity.x > 0:
		$AnimatedSprite2D.flip_h = true
	
	giroSuelo()
	move_and_slide()
