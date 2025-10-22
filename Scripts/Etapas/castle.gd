extends Node2D

@onready var ost = $Musica/Soundtrack
func _ready():
	for node in get_tree().get_nodes_in_group("Pausa"):
		node.set_process_input(true)
	for node in get_tree().get_nodes_in_group("HUD"):
		node.show()
	
	ost.play()
	
	for static_body in get_node("Plataformas Voladoras").get_children():
		if static_body.has_node("AnimatedSprite2D"):
			var anim_sprite = static_body.get_node("AnimatedSprite2D")
			anim_sprite.play() 
	
	var trampas_node = get_node("Trampas")
	for child in trampas_node.get_children():
		if child is AnimatedSprite2D:
			child.play() 
			
	var luces_node = get_node("Luces")
	for child in luces_node.get_children():
		if child is AnimatedSprite2D:
			child.play()
	
	var agua_node = get_node("Agua")
	for child in agua_node.get_children():
		if child is AnimatedSprite2D:
			child.play()
			

func _process(delta):
	pass
