extends CharacterBody2D


const SPEED = 300.0
var last_dir: Vector2
var is_dashing = true
var dash_speed = 1000.0
var dash_time = 0.2
var dash_timer = 0
var mov = Vector2.ZERO

func _physics_process(delta: float) -> void:
	dash_timer = clampf(dash_timer, 0, dash_time)
	var dir = Input.get_vector("left-joy-left", "left-joy-right", "left-joy-up", "left-joy-down")
	if dir != Vector2.ZERO:
		mov = dir * SPEED
	else:
		mov = velocity.move_toward(
		Vector2.ZERO,
		SPEED * 3.0 * delta
	)
		
	if dir != Vector2.ZERO && dash_timer == 0:
		last_dir = dir
	if Input.is_action_just_pressed("dash") && dash_timer == 0:
		if(dir == Vector2.ZERO): 	
			$CPUParticles2D.emitting = true
	
		dash_timer = dash_time
		velocity = last_dir.normalized() * dash_speed
	
	if dash_timer != 0:
		dash_timer -= delta
		velocity = velocity.move_toward(Vector2.ZERO, SPEED * 5.0 * delta)
	else: 
		velocity = mov
	
	TimeManager.time_factor = clampf(get_real_velocity().length()/SPEED,TimeManager.MIN_TIME_FACTOR, TimeManager.MAX_TIME_FACTOR)
	
		
	if(velocity.x < 0):
		$Sprite2D.flip_h = true
	else:
		$Sprite2D.flip_h = false	
	
	
	move_and_slide()
