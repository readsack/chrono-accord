extends CharacterBody2D

@export var SPEED = 300.0

@export var player: CharacterBody2D
func _physics_process(delta: float) -> void:
	
	
	var dir = (player.global_position - global_position)
	if(dir.length() > 200.0): 
		velocity = SPEED * dir.normalized()
	else:
		velocity = velocity.move_toward(Vector2.ZERO, delta * SPEED * 3.0)
	move_and_slide()
	
