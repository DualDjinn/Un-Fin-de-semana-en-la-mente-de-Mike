extends CanvasModulate


@export var gradient_text:GradientTexture1D

@onready var player = $"../../../MikeCarrera"


var start_position: Vector2  # Posición inicial del jugador
var total_distance: float = 0  # Distancia total recorrida
var max_distance: float = 10000.00


func _process(delta: float) -> void:
	if player:
		update_lighting_based_on_distance()
	

# Función que actualiza la iluminación en función de la distancia
func update_lighting_based_on_distance():
	var distance_traveled = start_position.distance_to(player.global_position)
	
	# Calcula el factor de gradiente basado en la distancia
	var gradient_position = clamp(distance_traveled / max_distance, 0.0, 1.0)
	
	var new_color = gradient_text.gradient.sample(gradient_position)
	self.color = new_color
