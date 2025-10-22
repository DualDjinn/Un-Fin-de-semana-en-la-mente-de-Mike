extends Node

var checkpoint_actual : Checkpoint
var player : Player
#var tiempo:float = 0.0
#var delta: float


func respawn_player():
	if checkpoint_actual != null:
		player.position = checkpoint_actual.global_position
		#var new_tiempo = _process(delta)
		#print(new_tiempo)

#func _process(delta: float):
	#tiempo += delta
	#var value = (sin(tiempo *0.06 - PI / 2) + 1.0) / 2.0
	#return value
	
	
	
	
