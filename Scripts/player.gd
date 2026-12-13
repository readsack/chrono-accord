extends CharacterBody2D


const SPEED = 300.0
var last_dir: Vector2
var is_dashing = true
var dash_speed = 900.0
var dash_time = 0.2
var dash_timer = 0
func _physics_process(delta: float) -> void:
	dash_timer = clampf(dash_timer, 0, dash_time)
	var dir = Input.get_vector("left-joy-left", "left-joy-right", "left-joy-up", "left-joy-down")
	var mov = Vector2.ZERO
	mov = dir * SPEED
	
	if dir != Vector2.ZERO && dash_timer == 0:
		last_dir = dir
		
	if Input.is_action_just_pressed("dash") && dash_timer == 0:
		dash_timer = dash_time
	
	if dir.length() > 0:
		TimeManager.time_factor = 1.0
	if dash_timer != 0:
		TimeManager.time_factor = 1.2
		dash_timer -= delta
		velocity = last_dir.normalized() * dash_speed
	else: 
		velocity = mov
		
	if(velocity.x < 0):
		$Sprite2D.flip_h = true
	else:
		$Sprite2D.flip_h = false	
		
	move_and_slide()
