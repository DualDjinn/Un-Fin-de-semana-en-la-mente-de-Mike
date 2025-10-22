extends Camera2D

# Variables de control del terremoto
var shaking = false
var shake_intensity = 10  # Intensidad del terremoto (ajústalo a tu gusto)
var shake_duration = 0.5  # Duración del terremoto en segundos
var shake_timer = 0.0
var delay_timer = 4.0  # Tiempo de espera antes de que comience el terremoto
var delay_active = false

# Función para activar el terremoto con retraso
func start_earthquake(intensity: float, duration: float, delay: float) -> void:
	shake_intensity = intensity
	shake_duration = duration
	shake_timer = duration
	delay_timer = delay
	delay_active = true  # Activa el temporizador de espera

# Función para actualizar la cámara cada fotograma
func _process(delta: float) -> void:
	if delay_active:
		delay_timer -= delta
		if delay_timer <= 0:
			# Comienza el terremoto después de que pase el retraso
			shaking = true
			delay_active = false

	if shaking:
		# Aplica un pequeño desplazamiento aleatorio
		position.x = randf_range(-shake_intensity, shake_intensity)
		position.y = randf_range(-shake_intensity, shake_intensity)
		
		# Reduce el tiempo restante del terremoto
		shake_timer -= delta
		if shake_timer <= 0:
			# Si el tiempo termina, detiene el terremoto
			shaking = false
			position = Vector2.ZERO  # Restaura la posición original de la cámara
