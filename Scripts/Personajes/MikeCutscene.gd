extends AnimatedSprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$"../Path2D/PathFollow2D/CameraEscena".start_earthquake(7, 5.0, 3.0)  
	# Intensidad de 10, duración de 1 segundo y retraso de 4 segundos

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
