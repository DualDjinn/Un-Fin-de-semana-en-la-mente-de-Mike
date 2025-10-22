extends CharacterBody2D


const SPEED = 200.0
const JUMP_VELOCITY = -270.0

var bloquear_mike = false

@export var knockbackPower: int = 500


func _physics_process(delta: float) -> void:
	
	if bloquear_mike == true:
		return
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		$CollisionShape2D/AnimatedSprite2D.play("fall")

	
	var direction := Input.get_axis("izquierda", "derecha")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		
	if direction > 0:
		$CollisionShape2D/AnimatedSprite2D.scale.x = 1
	if direction < 0:
		$CollisionShape2D/AnimatedSprite2D.scale.x = -1
	
	if is_on_floor():
		if velocity.x == 0:
			$CollisionShape2D/AnimatedSprite2D.play("idle")
		else:
			$CollisionShape2D/AnimatedSprite2D.play("walk")
		
	else:
		if velocity.y < 0:
			$CollisionShape2D/AnimatedSprite2D.play("jump")
		else:
			$CollisionShape2D/AnimatedSprite2D.play("fall")
 		
	move_and_slide()
	
