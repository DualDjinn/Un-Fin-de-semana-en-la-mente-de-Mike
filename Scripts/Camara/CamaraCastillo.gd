extends Camera2D

@export var personaje: CharacterBody2D
@onready var size: Vector2i = get_viewport_rect().size

func _ready() -> void:
	update_position()

func _physics_process(delta: float) -> void:
	update_position()

# Para saber en qué posición de la matriz se encuentra el jugador
func update_position() -> void:
	# Verificar si el personaje aún es válido
	if is_instance_valid(personaje):
		var current_cell: Vector2i = Vector2i(personaje.global_position) / size
		global_position = (current_cell * size)
	else:
		# Si el personaje ha sido eliminado, no hacer nada
		pass
