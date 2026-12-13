extends CharacterBody2D

var min_world_speed: float = 0.05
@export var player: CharacterBody2D
func _physics_process(_delta: float) -> void:
	
	var dir = (player.global_position - global_position)
	velocity = 200 * dir.normalized() * TimeManager.time_factor
	move_and_slide()
