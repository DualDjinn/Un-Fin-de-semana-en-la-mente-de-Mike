extends Node2D

@onready var personaje: CharacterBody2D = $MikeCarrera
@onready var agua_elevada: Node2D = $AguaElevada 
@onready var camara: Camera2D = get_node("Camera2D2")
@onready var ost = $Musica/AudioStreamPlayer2D

var posicion_inicial_camara: Vector2
var posicion_inicial_agua: Vector2
var muerto: bool = false

func _ready():
		
	posicion_inicial_agua = agua_elevada.global_position
	
	for node in get_tree().get_nodes_in_group("Pausa"):
		node.set_process_input(true)
	for node in get_tree().get_nodes_in_group("HUD"):
		node.show()
	
	ost.play()
	var agua_node = get_node("Agua")
	for child in agua_node.get_children():
		if child is AnimatedSprite2D:
			child.play()
			
	for child in agua_elevada.get_children():
		if child is AnimatedSprite2D:
			child.play()

func _process(delta):

	if is_instance_valid(camara) and is_instance_valid(agua_elevada):
			# Mueve el agua junto con la cámara
		agua_elevada.global_position.y = camara.global_position.y 

# Función para verificar si el personaje está por debajo de la cámara
#func verificar_posicion_personaje() -> void:
#	if is_instance_valid(camara) and is_instance_valid(personaje):
#		if personaje.global_position.y > camara.global_position.y + camara.get_viewport_rect().size.y:
#			personaje.muerte()
			# Espera 1.2 segundos antes de resetear la posición de la cámara y el agua
#			if get_tree() != null:
#				await get_tree().create_timer(1.2).timeout
#				reset_posiciones()

# Resetea las posiciones de la cámara y el agua
#func reset_posiciones():
#	camara.global_position = posicion_inicial_camara
#	agua_elevada.global_position = posicion_inicial_agua
