extends CharacterBody2D

const SPEED = 70.0  # Velocidad constante

func _ready() -> void:
	$AnimatedSprite2D.flip_h = true
	velocity.x = -SPEED  # Empieza moviéndose hacia la izquierda
	$AnimatedSprite2D.play("walk")

func suelo() -> bool:
	return $AnimatedSprite2D/piso.is_colliding()

func giro_suelo():
	# Cambia de dirección si no hay suelo debajo del enemigo
	if not suelo():
		velocity.x = -velocity.x  # Invertir la dirección de la velocidad
		$AnimatedSprite2D.flip_h = !$AnimatedSprite2D.flip_h  # Cambia la dirección del sprite

func _physics_process(delta: float) -> void:
	# Cambia de dirección si el enemigo choca con una pared
	if is_on_wall():
		velocity.x = -velocity.x  # Invertir la dirección de la velocidad
		$AnimatedSprite2D.flip_h = !$AnimatedSprite2D.flip_h  # Cambia la dirección del sprite
	
	# Verificar si el enemigo debe girar al llegar al borde
	giro_suelo()
	
	# Actualizar velocidad en la dirección de movimiento
	velocity.x = SPEED if !$AnimatedSprite2D.flip_h else -SPEED
	
	# Aplicar movimiento sin argumentos
	move_and_slide()
