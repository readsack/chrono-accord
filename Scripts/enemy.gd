extends CharacterBody2D

@export var SPEED = 375.0

@export var player: CharacterBody2D
func _physics_process(_delta: float) -> void:
	var dir = (player.global_position - global_position)
	velocity = SPEED * dir.normalized()
	move_and_slide()
