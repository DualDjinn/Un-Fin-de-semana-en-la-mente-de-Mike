extends Node


@onready var texto = $Texto3
@onready var video = $VideoStreamPlayer
@onready var timer = $Timer


func _ready():
	for node in get_tree().get_nodes_in_group("HUD"):
		node.hide()
	texto.text = ""  # Inicia con el texto vacío
	show_next_text()  # Muestra el primer texto


func _process(delta):
	pass

var intro_texts = ["[font_size=15]Exhausto, agotado y abrumado. Tanto fue el susto que Mike no se dio cuenta que paso por un pueblo mientras escapaba de la bestia.",
"[font_size=15]Mas aun, no se dio cuenta cuando la vendedora del pueblo le gritaba que era peligroso el camino que estaba tomando.",
"[font_size=15]Ya en el cementerio, se dio cuenta que la oscuridad de la noche no lo dejaría volver, y al frente lo único que podía ver era un castillo.",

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
	get_tree().change_scene_to_file("res://Scenes/Etapas/Etapa3.tscn")
