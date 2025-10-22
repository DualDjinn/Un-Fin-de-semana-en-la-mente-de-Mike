extends Node


@onready var texto = $Texto5
@onready var video = $VideoStreamPlayer
@onready var timer = $Timer


func _ready():
	for node in get_tree().get_nodes_in_group("HUD"):
		node.hide()
	texto.text = ""  # Inicia con el texto vacío
	show_next_text()  # Muestra el primer texto


func _process(delta):
	pass

var intro_texts = ["[font_size=15]Igual creer que en un castillo, escondido detrás de un cementerio encontraría ayuda, fue un pensamiento demasiado optimista para Mike.",
"[font_size=15]De ayuda nada encontró ahí, solo más terror de criaturas inexplicables, trampas mortales y pasadizos que lo llevaban a lugares más horribles que la anterior habitación.",
"[font_size=15]Por lo menos antes estaba en tierra, ahora solo pensaba cuanto faltaría para llegar al fondo de aquel pozo por el cual caía y no parecía tener fin."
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
	get_tree().change_scene_to_file("res://Scenes/Etapas/Etapa5.tscn")
