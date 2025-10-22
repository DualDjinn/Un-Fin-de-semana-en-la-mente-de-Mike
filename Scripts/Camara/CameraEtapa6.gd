extends Camera2D

@onready var earthquake_sound = $"../../../Musica/Terremoto"
var piedra_scene = preload("res://Scenes/Objetos/piedra.tscn")

# Variables de control del terremoto
var shaking = false
var shake_intensity = 10  # Intensidad del terremoto 
var shake_duration = 4.0  # Duración del terremoto en segundos
var shake_timer = 0.0
var delay_time = 5.0  # Tiempo de espera entre temblores en segundos
var delay_timer = 0.0  # Temporizador para el tiempo entre temblores
var original_position: Vector2 

# Variables para el spawn de piedras
var spawn_timer: Timer
var stop_timer: Timer

func _ready() -> void:
	original_position = position
	
	# Configurar temporizador de spawn de piedras
	spawn_timer = Timer.new()
	spawn_timer.wait_time = 0.1
	spawn_timer.one_shot = false
	spawn_timer.connect("timeout", Callable(self, "_spawn_piedra"))
	add_child(spawn_timer)

	# Configurar temporizador para detener la caída de piedras
	stop_timer = Timer.new()
	stop_timer.wait_time = shake_duration
	stop_timer.one_shot = true
	stop_timer.connect("timeout", Callable(self, "_stop_spawning"))
	add_child(stop_timer)

# Función para activar el terremoto
func start_earthquake(intensity: float, duration: float) -> void:
	shake_intensity = intensity
	shake_duration = duration
	shake_timer = duration
	shaking = true
	delay_timer = 0.0

	# Iniciar sonido de terremoto y caída de piedras
	earthquake_sound.play()
	spawn_timer.start()
	stop_timer.start()

func _process(delta: float) -> void:
	if shaking:
		# Movimiento de la cámara para el temblor
		position.y = original_position.y + randf_range(-shake_intensity, shake_intensity)
		
		shake_timer -= delta
		if shake_timer <= 0:
			shaking = false
			position = original_position  # Restaurar posición original de la cámara

	# Temporizador de espera para repetir el terremoto
	if not shaking:
		delay_timer += delta
		if delay_timer >= delay_time:
			start_earthquake(shake_intensity, shake_duration)

# Función para generar una piedra en una posición aleatoria
func _spawn_piedra() -> void:
	var piedra_instance = piedra_scene.instantiate()
	add_child(piedra_instance)
	piedra_instance.position = Vector2(randf_range(0, 4000), 0)  # Ajusta el valor de '800' al ancho de tu escena
	piedra_instance.position = Vector2(randf_range(0, 800), 0)
# Función para detener la caída de piedras
func _stop_spawning() -> void:
	spawn_timer.stop()
