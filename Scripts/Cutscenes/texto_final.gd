extends Node


@onready var texto = $Texto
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
		

var intro_texts = ["[font_size=11]",
"[font_size=17]Luego de 2 días, Mike al fin pudo ver otra persona. Alguien a quien contarle todo por lo que había pasado.", 
"[font_size=13]              Amigo no entiendo que me esta contado, en este bosque no hay 
		   abejas gigantes, lobos, ni mucho menos esqueletos o castillos.",
"[font_size=13]              De verdad no comprendo cómo te perdiste 2 días, si tu 
		   cabaña está en la montaña de al lado, mira desde aquí se puede 
		   ver.",
"[font_size=18]              Creo que vas a necesitar más de un fin de 
				semana para recuperarte."
]


var current_text_index = 0  # Índice del texto actual

# Función que muestra el siguiente texto en la lista
func show_next_text():
	if current_text_index < intro_texts.size():
		texto.text = intro_texts[current_text_index]  # Muestra el texto actual
		current_text_index += 1  # Pasa al siguiente texto
		timer.start()  # Inicia el Timer para el próximo texto


func _on_timer_timeout() -> void:
	show_next_text()  # Muestra el siguiente texto cuando el Timer termine
