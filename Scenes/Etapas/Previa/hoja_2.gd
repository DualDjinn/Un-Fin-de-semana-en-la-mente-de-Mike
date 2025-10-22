extends Node


@onready var texto = $Texto2
@onready var video = $VideoStreamPlayer
@onready var timer = $Timer


func _ready():
	for node in get_tree().get_nodes_in_group("HUD"):
		node.hide()
	texto.text = ""  # Inicia con el texto vacío
	show_next_text()  # Muestra el primer texto


func _process(delta):
	pass

var intro_texts = ["[font_size=16]Aquellos bellos paisajes que llevaba muy poco tiempo disfrutando, se transformaron en una pista de carreras.",
"[font_size=16]Mike no lo podía creer, pasó de una relajante caminata a ser perseguido por un lobo.",
"[font_size=16]Ahora lo único que le quedaba era correr o terminaría siendo despedazado por ese animal.",
"[font_size=16]¿Cuánto tendría que correr? ¿Cuál sería el mejor camino para escapar?
Todo esto parecía una serie de eventos muy desafortunados para ser ciertos..."
]


var current_text_index = 0  # Índice del texto actual

# Función que muestra el siguiente texto en la lista
func show_next_text():
	if current_text_index < intro_texts.size():
		texto.text = intro_texts[current_text_index]  # Muestra el texto actual
		current_text_index += 1  # Pasa al siguiente texto
		timer.start()  # Inicia el Timer para el próximo texto
	else:
		end_intro()  # Si no hay más textos, termina la introducción


func _on_timer_timeout() -> void:
	show_next_text()  # Muestra el siguiente texto cuando el Timer termine

# Función que se ejecuta al finalizar la introducción
func end_intro():
	# Aquí puedes cargar la siguiente escena o iniciar el juego
	get_tree().change_scene_to_file("res://Scenes/Etapas/Etapa2.tscn")
