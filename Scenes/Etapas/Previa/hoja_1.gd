extends Node


@onready var texto = $Texto1
@onready var video = $VideoStreamPlayer
@onready var timer = $Timer


func _ready():
	for node in get_tree().get_nodes_in_group("HUD"):
		node.hide()
	for node in get_tree().get_nodes_in_group("Pausa"):
		node.set_process_input(true)
	texto.text = ""  # Inicia con el texto vacío
	show_next_text()  # Muestra el primer texto


func _process(delta):
	pass
		

var intro_texts = ["[font_size=11]Mike había estado trabajando duro durante meses, acumulando estrés y largas horas frente a su computadora. 
Decidió que necesitaba un descanso. Aprovechando un fin de semana largo, se tomó dos días libres para desconectarse del mundo y relajarse en la naturaleza.", 
"[font_size=11]El plan era sencillo, conducir hasta una cabaña, disfrutar del paisaje, respirar aire fresco y olvidar por un momento todas las preocupaciones del trabajo.", 
"[font_size=11]Una vez llego a su locación, decidió que era una buena idea partir en la mañana, dar un paseo por el bosque y escalar la montaña más alta que viera.",
"[font_size=11]Algo que no hemos contado de Mike, es que sufre de alucinaciones y delirios de persecución, y eso no es problema ya que él se medica. El problema para el, es que olvido sus medicamentos en casa."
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
	get_tree().change_scene_to_file("res://Scenes/Etapas/Etapa1.tscn")
