@tool
extends Area2D

@export var TILE_SIZE:int = 16
@export var ROOMPOSITION:=Vector2i.ZERO
@export var ROOMSIZE := Vector2.ZERO
@export var update:bool = false
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if update:
		$CollisionShape2D.shape.size = Vector2(TILE_SIZE, TILE_SIZE)
		$"CollisionShape2D".scale = ROOMSIZE
		update = false
