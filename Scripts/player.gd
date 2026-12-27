extends CharacterBody2D

@export var SPEED = 600.0
@export var ACCEL = 4200.0
@export var REV_ACCEL = 12600.0
@export var DECEL = 4200.0
@export var DASH_TIME:float = 0.05
@export var DASH_SPEED = 1500.0

var LAST_DIR = Vector2.ZERO

enum STATE{IDLE, WALKING, DASHING, KB}

var current = STATE.IDLE

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("dash"):
		$DashTimer.set_timer(DASH_TIME)
		current = STATE.DASHING
		velocity = LAST_DIR * DASH_SPEED

func _physics_process(delta: float) -> void:
	var dir_y = Input.get_axis("left-joy-up", "left-joy-down")
	var dir_x = Input.get_axis("left-joy-left", "left-joy-right")
	var dir = Vector2(dir_x, dir_y).normalized()
	
	
	
	if current == STATE.KB:
		pass
	elif current == STATE.DASHING:
		velocity = LAST_DIR * DASH_SPEED
	else:
		if dir != Vector2.ZERO:
			
			var eff_accel = ACCEL
			if velocity.dot(dir) < 0:
				eff_accel = REV_ACCEL
			
			LAST_DIR = dir
			velocity = velocity.move_toward(dir.normalized() * SPEED, eff_accel * delta)
		else:
			velocity = velocity.move_toward(Vector2.ZERO, DECEL * delta)
		if (velocity.length() < 1.0):
			current = STATE.IDLE
		else:
			current = STATE.WALKING
	move_and_slide()


func _on_dash_timer_timeout() -> void:
	current = STATE.IDLE
