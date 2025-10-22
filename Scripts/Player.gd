extends CharacterBody2D

var player_speed = 150
var player_jump_speed = 375
var mirando_derecha = true
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity") * 2.0
var climbing = false
var liana = false
var door = false
var door_castillo = false
var door_cave = false
@onready var animPlayer: AnimatedSprite2D = $AnimatedSprite2D
@onready var deathSound: AudioStreamPlayer = $Death
@onready var jumpSound: AudioStreamPlayer = $Jump
var current_animation = ""
var attacking = false
var coins_collected = 0
var is_dead = false
var has_jumped = false
var is_walking = false

func _process(delta):
	if not is_dead:
		Open_Door()
		Open_DoorCastillo()
		Open_Cave()

func _physics_process(delta: float) -> void:
	if not is_dead:
		if not climbing and not liana:
			velocity.y += gravity * delta  # Aplicar gravedad solo cuando no está escalando
		else:
			velocity.y = 0  # Resetear velocidad vertical al escalar
			if Input.is_action_pressed("arriba"):
				velocity.y = -player_speed
			elif Input.is_action_pressed("abajo"):
				velocity.y = player_speed

		player_movement()
		Anim_Update()
		player_jump(delta)
		move_and_slide()

func Anim_Update():
	if not is_dead:
		var new_animation = ""
		if climbing:
			new_animation = "Climbing"
		elif liana: 
			new_animation = "Liana"
		elif attacking:
			new_animation = "Attack"
		elif not is_on_floor():
			new_animation = "Jump"
		elif velocity.x != 0:
			new_animation = "Run"
		else:
			new_animation = "Idle"

		if climbing:
			if velocity.y == 0 and velocity.x == 0:
				if animPlayer.is_playing() and current_animation == "Climbing":
					animPlayer.stop()
					current_animation = "Climbing"
				return
			if not animPlayer.is_playing() or current_animation != "Climbing":
				animPlayer.play("Climbing")
				current_animation = "Climbing"
			
		elif liana and velocity.y == 0 and velocity.x == 0:
			if not animPlayer.is_playing() or current_animation != "Liana":
				animPlayer.play("Liana")
				current_animation = "Liana"
		else:
			if new_animation != current_animation:
				if animPlayer.is_playing():
					animPlayer.stop()
				animPlayer.play(new_animation)
				current_animation = new_animation

		# Detener la animación si no hay ninguna animación que reproducir
		if new_animation == "":
			if animPlayer.is_playing():
				animPlayer.stop()
			current_animation = ""

func player_movement():
	if not is_dead:
		var input_axis = Input.get_axis("izquierda", "derecha")
		velocity.x = input_axis * player_speed
		if velocity.x != 0:
			if not is_walking:
				is_walking = true
		else:
			if is_walking:
				is_walking = false
		if velocity.x != 0:
			if (mirando_derecha and velocity.x < 0) or (not mirando_derecha and velocity.x > 0):
				animPlayer.scale.x *= -1
				mirando_derecha = !mirando_derecha


func player_jump(delta: float) -> void:
	if not is_dead:
		if is_on_floor():
			# Permitir saltar solo si el jugador está en el suelo y se presiona la tecla de salto
			if Input.is_action_just_pressed("salto"):
				velocity.y = -player_jump_speed
				jumpSound.play()  # Reproducir sonido de salto
				has_jumped = true  # Marcar que el juador ha saltado
		else:
			# Restablecer el estado de salto cuando el juador vuelve al suelo
			if is_on_floor() and has_jumped:
				has_jumped = false  # Permitir otro salto

func _input(event: InputEvent) -> void:
	if not is_dead:
		if event.is_action_pressed("atacar"):
			if not attacking:
				attacking = true
		elif event.is_action_released("atacar"):
			attacking = false

		if Input.is_action_just_pressed("resetear"):
			get_tree().reload_current_scene()

func Open_Door() -> void:
	if door and Input.is_action_just_pressed("arriba"):
		velocity = Vector2.ZERO
		get_tree().change_scene_to_file("res://Scenes/Etapas/Previa/previa_etapa_4.tscn")

func Open_DoorCastillo() -> void:
	if door_castillo:
		velocity = Vector2.ZERO
		get_tree().change_scene_to_file("res://Scenes/Etapas/Previa/previa_etapa_5.tscn")

func Open_Cave() -> void:
	if door_cave:
		velocity = Vector2.ZERO
		get_tree().change_scene_to_file("res://Scenes/Etapas/etapa_7.tscn")

func play_death_animation() -> void:
	if not is_dead:
		is_dead = true
		animPlayer.play("Death")
		deathSound.play()
		GameManager.player_died()

# Función para revivir al jugador después de morir
func revive():
	is_dead = false

	# Detenemos cualquier animación que esté reproduciéndose
	if animPlayer.is_playing():
		animPlayer.stop()

	# Reproducimos la animación de "Idle" desde el primer frame
	animPlayer.play("Idle")
	animPlayer.frame = 0  # Reiniciar al primer frame de la animación "Idle"
	
	velocity = Vector2.ZERO  # Resetear la velocidad
