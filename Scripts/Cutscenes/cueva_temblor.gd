extends Node2D

var piedra_scene = preload("res://Scenes/Objetos/piedra.tscn")
var spawn_timer: Timer
var duration_timer: Timer

func _ready() -> void:
	for node in get_tree().get_nodes_in_group("HUD"):
		node.hide()
	
	duration_timer = Timer.new()
	duration_timer.wait_time = 3.4 
	duration_timer.one_shot = true 
	duration_timer.connect("timeout", Callable(self, "_start_spawning"))
	add_child(duration_timer)
	duration_timer.start()

func _start_spawning() -> void:
	spawn_timer = Timer.new()
	spawn_timer.wait_time = 0.2  
	spawn_timer.one_shot = false 
	spawn_timer.connect("timeout", Callable(self, "_spawn_piedra"))  
	add_child(spawn_timer)
	spawn_timer.start()

	var stop_timer = Timer.new()
	stop_timer.wait_time = 4.0 
	stop_timer.one_shot = true  
	stop_timer.connect("timeout", Callable(self, "_stop_spawning"))
	add_child(stop_timer)
	stop_timer.start()

func _spawn_piedra() -> void:
	var piedra_instance = piedra_scene.instantiate()  
	add_child(piedra_instance)
	piedra_instance.position = Vector2(randf_range(0, 800), 0) 

func _stop_spawning() -> void:
	if spawn_timer:
		spawn_timer.stop()

func _process(delta: float) -> void:
	pass

func etapa2():
	get_tree().change_scene_to_file("res://Scenes/Etapas/Previa/previa_etapa_6.tscn")
