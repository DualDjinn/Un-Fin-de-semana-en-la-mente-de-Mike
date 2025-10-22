extends CharacterBody2D

# Variables para manejar velocidad y límites
var velocidad_actual = 20.0 # Velocidad inicial
var incremento_velocidad = 5.0 # Cuánto se incrementa la velocidad cada 2 segundos
var velocidad_maxima = 40.0 # Velocidad máxima permitida
var direccion = Vector2.UP # Dirección fija hacia arriba
var initial_position: Vector2
var multi = 1.0


# Timer para incrementar la velocidad
@onready var timer = $Timer

func _ready():
		
	initial_position = global_position
	# Configurar el Timer
	timer.wait_time = 2.0
	timer.one_shot = false
	timer.start()
	add_child(timer)
	# Conectar la señal del Timer
	timer.timeout.connect(_incrementar_velocidad)
	
	var agua = get_node("AguaElevada")
	for child in agua.get_children():
		if child is AnimatedSprite2D:
			child.play()

func _physics_process(delta):
	# Movimiento continuo hacia arriba
	velocity = direccion * velocidad_actual * multi
	move_and_slide()

func _incrementar_velocidad():
	# Incrementar velocidad hasta el límite máximo
	if velocidad_actual < velocidad_maxima:
		velocidad_actual += incremento_velocidad
		# Asegurarse de no superar la velocidad máxima
		velocidad_actual = min(velocidad_actual, velocidad_maxima)

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "MikeCarrera":
		multi = 0
		await get_tree().create_timer(1.4).timeout
		global_position = initial_position
		


func _on_area_check_area_entered(area: Area2D) -> void:
	if area.name == "Checkpoint":
		initial_position = position



func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.name == "MikeCarrera":
		multi = 1
