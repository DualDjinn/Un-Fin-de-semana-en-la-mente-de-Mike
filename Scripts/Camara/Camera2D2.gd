extends Camera2D

@export var personaje: CharacterBody2D

# Variables para manejar velocidad y límites
var velocidad_actual = 20.0 # Velocidad inicial
var incremento_velocidad = 5.0 # Cuánto se incrementa la velocidad cada 2 segundos
var velocidad_maxima = 40.0 # Velocidad máxima permitida

# Timer para incrementar la velocidad
@onready var timer = $Timer

func _ready():
	# Configurar el Timer
	timer.wait_time = 2.0
	timer.one_shot = false
	timer.start()
	add_child(timer)
	# Conectar la señal del Timer
	timer.timeout.connect(_incrementar_velocidad)

func _process(delta):
	# Movimiento continuo hacia arriba basado en la velocidad
	position.y -= velocidad_actual * delta

func _incrementar_velocidad():
	# Incrementar velocidad hasta el límite máximo
	if velocidad_actual < velocidad_maxima:
		velocidad_actual += incremento_velocidad
		# Asegurarse de no superar la velocidad máxima
		velocidad_actual = min(velocidad_actual, velocidad_maxima)
		print("Velocidad de la cámara:", velocidad_actual)
	else:
		print("La velocidad máxima ha sido alcanzada:", velocidad_actual)
