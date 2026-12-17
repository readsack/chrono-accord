extends Sprite2D

var velocity: Vector2 = Vector2.ZERO
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _process(delta) -> void:
	global_position += velocity * 800 * delta


	
