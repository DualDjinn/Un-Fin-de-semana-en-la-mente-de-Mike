extends CharacterBody2D
class_name Player

const SPEED = 240.0
const JUMP_VELOCITY = -330.0
const escalar_velocidad = -120

var muerto = false
var escalera = false
var liana = false
var lateral = false
var agarrePared = false
var saltoDisponible = true

@onready var sonidoMuerte: AudioStreamPlayer =  $Muerte
@onready var sonidoSalto: AudioStreamPlayer =  $Salto

@onready var detection_area = $Area2D
@onready var animacion_muerte = $AnimatedSprite2D
@export var coyoteTiempo = 0.3



func _ready() -> void:
	gameManagment.player = self


func _physics_process(delta: float) -> void:
	var direction := Input.get_axis("izquierda", "derecha")
	var current_scene = get_tree().current_scene
	#print("La escena actual es: ", current_scene.name)
	# Add the gravity.
	
	if not is_on_floor():
		velocity += get_gravity() * delta
		if saltoDisponible:
			get_tree().create_timer(coyoteTiempo).timeout.connect(Coyote_Timeout)
	else:
		saltoDisponible = true
	

	if current_scene.name == "Etapa1":
		if direction:
			velocity.x = direction * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
		
		if Input.is_action_just_pressed("salto") and is_on_floor():
			velocity.y = JUMP_VELOCITY
			sonidoSalto.play()
				
		if direction > 0:
			$AnimatedSprite2D.scale.x = 1
		# Puesto asi para que no pueda mirar atras
		if direction < 0:
			$AnimatedSprite2D.scale.x = -1
	
	elif current_scene.name == "Etapa2":
		if direction == 1:
			velocity.x = direction * SPEED
		else:
			velocity.x = move_toward(velocity.x, 150, SPEED)
		
		if Input.is_action_just_pressed("salto") and is_on_floor():
			sonidoSalto.play()
			velocity.y = JUMP_VELOCITY
		if direction > 0:
			$AnimatedSprite2D.scale.x = 1
		if direction < 0:
			$AnimatedSprite2D.scale.x = 1
		
		
	elif current_scene.name == "Etapa7":
		if direction:
			velocity.x = direction * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
		#para volar sacar   and is_on_floor():
		if Input.is_action_just_pressed("salto") and saltoDisponible:
			velocity.y = JUMP_VELOCITY * 0.7
			saltoDisponible = false
			sonidoSalto.play()
				
		if direction > 0:
			$AnimatedSprite2D.scale.x = 1
		# Puesto asi para que no pueda mirar atras
		if direction < 0:
			$AnimatedSprite2D.scale.x = -1
			
		if escalera:
			escalar()
		
		if liana:
			escalarLiana()
			
		if lateral:
			escalarLateral()
			
		if agarrePared:
			saltoDisponible = true
			agarre()
	
	elif current_scene.name == "EtapaTutorial":
		if direction:
			velocity.x = direction * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
		#para volar sacar   and is_on_floor():
		if Input.is_action_just_pressed("salto") and saltoDisponible:
			velocity.y = JUMP_VELOCITY 
			saltoDisponible = false
			sonidoSalto.play()
				
		if direction > 0:
			$AnimatedSprite2D.scale.x = 1
		# Puesto asi para que no pueda mirar atras
		if direction < 0:
			$AnimatedSprite2D.scale.x = -1
			
		if escalera:
			escalar()
		
		if liana:
			escalarLiana()
			
		if lateral:
			escalarLateral()
			
		if agarrePared:
			saltoDisponible = true
			agarre()
	
	elif current_scene.name == "Etapa3":
		var velocidadMovimiento = SPEED * 0.7
		if direction:
			velocity.x = direction * velocidadMovimiento
		else:
			velocity.x = move_toward(velocity.x, 0, velocidadMovimiento)
		
		if Input.is_action_just_pressed("salto") and saltoDisponible:
			velocity.y = JUMP_VELOCITY * 0.75
			saltoDisponible = false
			sonidoSalto.play()

		if direction > 0:
			$AnimatedSprite2D.scale.x = 1
		if direction < 0:
			$AnimatedSprite2D.scale.x = -1
		
		if escalera:
			escalar()
		if liana:
			escalarLiana()
		if lateral:
			escalarLateral()
		if agarrePared:
			agarre()
	
	elif current_scene.name == "Etapa4":
		var velocidadMovimiento = SPEED * 0.6
		if direction:
			velocity.x = direction * velocidadMovimiento
		else:
			velocity.x = move_toward(velocity.x, 0, velocidadMovimiento)
		
		if Input.is_action_just_pressed("salto") and saltoDisponible:
			velocity.y = JUMP_VELOCITY * 0.75
			saltoDisponible = false
			sonidoSalto.play()

		if direction > 0:
			$AnimatedSprite2D.scale.x = 1
		if direction < 0:
			$AnimatedSprite2D.scale.x = -1
		
		if escalera:
			escalar()
		if liana:
			escalarLiana()
		if lateral:
			escalarLateral()
		if agarrePared:
			agarre()
	
	
	elif current_scene.name == "Etapa5" || current_scene.name == "Etapa6":
		var velocidadMovimiento = SPEED * 0.8  
		
		if direction:
			velocity.x = direction * velocidadMovimiento
		else:
			velocity.x = move_toward(velocity.x, 0, velocidadMovimiento)
		
		if Input.is_action_just_pressed("salto") and saltoDisponible:
			velocity.y = JUMP_VELOCITY * 0.75 
			saltoDisponible = false
			sonidoSalto.play()
		if direction > 0:
			$AnimatedSprite2D.scale.x = 1
		elif direction < 0:
			$AnimatedSprite2D.scale.x = -1
		
		if escalera:
			escalar()
		if liana:
			escalarLiana()
		if lateral:
			escalarLateral()
		if agarrePared:
			agarre()
	
	if is_on_floor():
		if velocity.x == 0:
			$AnimatedSprite2D.play("Idle")
		else:
			$AnimatedSprite2D.play("Run")
		
	elif !is_on_floor() and not escalera and not liana and not lateral and not agarrePared:
		if velocity.y < 0:
			$AnimatedSprite2D.play("Jump")
		else:
			$AnimatedSprite2D.play("Fall")
	
		 		
	move_and_slide()

var gameManager = GameManager
		
func muerte():
	if not muerto:
		muerto = true
		detection_area.monitoring = false
		gameManager.player_died()
		animacion_muerte.animation = "death"
		animacion_muerte.play()
		sonidoMuerte.play()
		set_physics_process(false)
		if get_tree() != null:
			await get_tree().create_timer(1.4).timeout
		on_animation_finished()

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemigo") && not muerto:
		print(muerto)
		print("Golpeado")
		muerto = true
		detection_area.monitoring = false
		gameManager.player_died()
		animacion_muerte.animation = "death"
		animacion_muerte.play()
		sonidoMuerte.play()
		set_physics_process(false)
		if get_tree() != null:
			await get_tree().create_timer(1.4).timeout
		on_animation_finished()


func on_animation_finished():
	if animacion_muerte.animation == "death":  # Asegura que la animación es la de muerte
		gameManagment.respawn_player()
		detection_area.monitoring = true
		muerto = false
		set_physics_process(true)


func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.name == "Escalera":
		escalera = true
		$AnimatedSprite2D.play("Escalar")
	elif area.name == "Liana":
		liana = true
		$AnimatedSprite2D.play("Liana")
	elif area.name == "AgarreMike":
		agarrePared = true
		$AnimatedSprite2D.play("agarre")
	saltoDisponible = false
	
func _on_area_2d_area_exited(area: Area2D) -> void:
	if area.name == "Escalera":
		escalera = false
	elif area.name == "Liana":
		liana = false
	elif area.name == "AgarreMike":
		agarrePared = false
	saltoDisponible = true


func _on_manos_area_entered(area: Area2D) -> void:
	if area.name == "LianaLateral":
		$AnimatedSprite2D.play("MovimientoLateral")
		lateral = true

func _on_manos_area_exited(area: Area2D) -> void:
	if area.name == "LianaLateral":
		lateral = false

func Coyote_Timeout():
	saltoDisponible = false

func escalar():
	if Input.is_action_pressed("arriba"):
		velocity.y = escalar_velocidad
		$AnimatedSprite2D.play("Escalar")
		if Input.is_action_pressed("salto") and not is_on_floor():
			velocity.y = JUMP_VELOCITY * 0.7
			sonidoSalto.play()
	elif Input.is_action_pressed("abajo"):
		velocity.y = -escalar_velocidad * 0.7
		$AnimatedSprite2D.play("Escalar")
		if Input.is_action_pressed("salto") and not is_on_floor():
			velocity.y = JUMP_VELOCITY * 0.7
			sonidoSalto.play()
	else:
		velocity.y = 0
		$AnimatedSprite2D.stop()
		if Input.is_action_pressed("salto") and not is_on_floor() and velocity.y != 0:
			velocity.y = JUMP_VELOCITY
			sonidoSalto.play()
		
func escalarLiana():
	if Input.is_action_pressed("arriba"):
		velocity.y = escalar_velocidad
		$AnimatedSprite2D.play("Liana")
		if Input.is_action_pressed("salto") and not is_on_floor():
			velocity.y = JUMP_VELOCITY * 0.7
			sonidoSalto.play()
	elif Input.is_action_pressed("abajo"):
		velocity.y = -escalar_velocidad
		$AnimatedSprite2D.play("Liana")
		if Input.is_action_pressed("salto") and not is_on_floor():
			velocity.y = JUMP_VELOCITY * 0.7
			sonidoSalto.play()
	else:
		velocity.y = 0
		$AnimatedSprite2D.stop()
		if Input.is_action_pressed("salto") and not is_on_floor():
			velocity.y = JUMP_VELOCITY * 0.7
			sonidoSalto.play()


func escalarLateral():
	if Input.is_action_pressed("izquierda"):
		velocity.y = 0
		velocity.x = escalar_velocidad
		$AnimatedSprite2D.play("MovimientoLateral")
		if Input.is_action_pressed("salto"):
			velocity.y = JUMP_VELOCITY * 0.8
			sonidoSalto.play()
	elif Input.is_action_pressed("derecha"):
		velocity.y = 0
		velocity.x = -escalar_velocidad
		$AnimatedSprite2D.play("MovimientoLateral")
		if Input.is_action_pressed("salto"):
			velocity.y = JUMP_VELOCITY * 0.8
			sonidoSalto.play()
	else:
		velocity.y = 0
		$AnimatedSprite2D.stop()
		if Input.is_action_pressed("salto"):
			velocity.y = JUMP_VELOCITY * 0.8
			sonidoSalto.play()

func agarre():
	if Input.is_action_pressed("arriba"):
		velocity.y = escalar_velocidad
		$AnimatedSprite2D.play("agarre")
		if Input.is_action_just_pressed("salto") and saltoDisponible:
			velocity.y = JUMP_VELOCITY * 0.8
			sonidoSalto.play()

	elif Input.is_action_pressed("abajo"):
		velocity.y = -escalar_velocidad
		$AnimatedSprite2D.play("agarre")
		if Input.is_action_just_pressed("salto") and saltoDisponible:
			velocity.y = JUMP_VELOCITY * 0.8
			sonidoSalto.play()

	else:
		velocity.y = 0
		$AnimatedSprite2D.stop()
		if Input.is_action_just_pressed("salto") and saltoDisponible and velocity.y != 0:
			velocity.y = JUMP_VELOCITY * 0.8
			sonidoSalto.play()
