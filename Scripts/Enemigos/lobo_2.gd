extends CharacterBody2D


const SPEED = -280.0
var initial_position: Vector2
var gameManager = GameManager



func _ready() -> void:
	initial_position = global_position
	velocity.x = SPEED
	$AnimatedSprite2D.play("Correr")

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


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "MikeCarrera":
		await get_tree().create_timer(1.4).timeout
		global_position = initial_position
