extends CharacterBody2D

const run = 70
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var attacking = false
var attack_animation_duration = 1.2  # Duración de la animación de ataque
var player = null
var original_flip_h = false  # Variable para guardar la orientación original

func _ready():
	velocity.x = run
	$AnimatedSprite2D.play("walk")
	$AttackArea2D.connect("body_entered", Callable(self, "_on_AttackArea2D_body_entered"))
	$AttackArea2D.connect("body_exited", Callable(self, "_on_AttackArea2D_body_exited"))
	# Activa el RayCast2D para detectar el suelo frente al personaje
	$RayCast2D.enabled = true
	_update_raycast_direction()

func _physics_process(delta):
	if not attacking:
		velocity.y += gravity
		
		# Detecta si está en una pared y cambia de dirección
		if is_on_wall():
			_change_direction()
		
		# Detecta si el RayCast2D no encuentra suelo y cambia de dirección
		if not $RayCast2D.is_colliding():
			_change_direction()

		move_and_slide()

func _change_direction():
	# Invierte la dirección en el eje x y ajusta el flip del sprite
	if !$AnimatedSprite2D.flip_h:
		velocity.x = -run
	else:
		velocity.x = run
	
	$AnimatedSprite2D.flip_h = velocity.x < 0
	
	# Actualiza la dirección del RayCast2D cuando el personaje cambia de dirección
	_update_raycast_direction()

func _update_raycast_direction():
	# Actualiza la posición del RayCast2D para que apunte en la dirección del movimiento
	if $AnimatedSprite2D.flip_h:
		$RayCast2D.position.x = -10  # Ajusta la posición a la izquierda cuando se voltea
	else:
		$RayCast2D.position.x = 10   # Ajusta la posición a la derecha cuando no está volteado

func _on_AttackArea2D_body_entered(body):
	if body.is_in_group("player"):
		player = body
		attacking = true

		# Guarda la orientación original
		original_flip_h = $AnimatedSprite2D.flip_h

		# Determina la dirección hacia el jugador y ajusta el flip
		if player.global_position.x < global_position.x:
			$AnimatedSprite2D.flip_h = true  # Mirar a la izquierda
		else:
			$AnimatedSprite2D.flip_h = false  # Mirar a la derecha
		
		$AnimatedSprite2D.play("attack")
		
		# Infligir daño al jugador
		if player.has_method("play_death_animation"):
			player.play_death_animation()

		# Ajusta el tiempo según la duración de la animación de ataque
		if get_tree() != null:
			await get_tree().create_timer(attack_animation_duration).timeout

		# Reposicionar el jugador al último checkpoint
		if get_tree() != null:
			var castle_scene = get_tree().current_scene
			if castle_scene.has_method("get_respawn_position"):
				player.global_position = castle_scene.get_respawn_position()

		# Revivir al jugador después de reposicionarlo
		if player.has_method("revive"):
			player.revive()
		
		attacking = false
		# Restaura la orientación original del sprite
		$AnimatedSprite2D.flip_h = original_flip_h
		$AnimatedSprite2D.play("walk")

func _on_AttackArea2D_body_exited(body):
	if body.is_in_group("player"):
		attacking = false
		$AnimatedSprite2D.play("walk")
