extends CharacterBody2D

@export var SPEED = 400.0
@export var DASH_TIME = 0.2
@export var DASH_SPEED = 1200.0

var last_dir = Vector2.RIGHT
var dash_timer = 0.0;
func _physics_process(delta: float) -> void:
	var input_dir = Input.get_vector("left-joy-left", "left-joy-right", "left-joy-up", "left-joy-down")
	if(input_dir != Vector2.ZERO && dash_timer <= 0): 
		last_dir = input_dir
	var dash = Input.is_action_just_pressed("dash")
	
	if(dash && dash_timer <= 0):
		dash_timer = DASH_TIME
		velocity = last_dir.normalized() * DASH_SPEED
		
	if(dash_timer > 0):
		dash_timer -= delta
		velocity = velocity.move_toward(Vector2.ZERO, delta * DASH_SPEED * 2.0)
	else:
		velocity = velocity.move_toward(input_dir * SPEED, delta * SPEED * 7.0)
	if velocity.x < 0:
		$Sprite2D.flip_h = true
	elif velocity.x > 0:
		$Sprite2D.flip_h = false
	move_and_slide()
