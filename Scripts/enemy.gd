extends CharacterBody2D

@export var SPEED = 375.0

@export var player: CharacterBody2D
var SHOOT_DUR = 0.2
var shoot_timer = 0.0

var KB_DUR = 0.3
var kb_timer = 0.0
var kb_power = 1500

func apply_kb(KB_POWER:float, dir:Vector2):
	if(kb_timer <= 0):
		kb_timer = KB_DUR
		kb_power = KB_POWER
		velocity = dir * KB_POWER

func _process(delta):
	$"Enemy Gun".target = player.global_position
	if(shoot_timer <= 0.0):
		$"Enemy Gun".shoot($"Enemy Gun".rotation)
		shoot_timer = SHOOT_DUR
	else:
		shoot_timer -= delta
		
		
	
func _physics_process(_delta: float) -> void:
	
	
	var dir = (player.global_position - global_position)
	if(kb_timer > 0):
		shoot_timer = SHOOT_DUR
		kb_timer -= _delta
		velocity = velocity.move_toward(Vector2.ZERO, _delta * kb_power * 5.0)
	else:
		if(dir.length() > 400.0): 
			velocity = SPEED * dir.normalized()
		else:
			velocity = velocity.move_toward(Vector2.ZERO, _delta * SPEED * 2.0)
	move_and_slide()
	if(velocity.x > 0):
		$Sprite2D.flip_h = true
	else:
		$Sprite2D.flip_h = false
		
	if(abs($"Enemy Gun".rotation) < PI/2.0 - 0.2):
		$"Enemy Gun".position.x = 5.0
	elif abs($"Enemy Gun".rotation) > PI/2.0 + 0.2:
		$"Enemy Gun".position.x = -5.0
		
	
