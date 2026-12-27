extends CharacterBody2D

@export var SPEED = 600.0
@export var ACCEL = 3000.0
@export var REV_ACCEL = 12600.0
@export var DECEL = 4200.0
@export var DASH_TIME:float = 0.1
@export var DASH_SPEED = 1200.0
@export var DASH_COOLDOWN = 1.0


var can_dash = true
var LAST_DIR = Vector2.RIGHT

enum STATE{IDLE, WALKING, DASHING, KB}

var current = STATE.IDLE
var last_anim = "idle"

func _ready() -> void:
	$AnimationPlayer.play('idle')

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("dash") and can_dash:
		$DashTimer.set_timer(DASH_TIME)
		current = STATE.DASHING
		velocity = LAST_DIR * DASH_SPEED
		can_dash = false
		
func _process(delta: float) -> void:

	var right_x = Input.get_joy_axis(0, JOY_AXIS_RIGHT_X)
	var right_y = Input.get_joy_axis(0, JOY_AXIS_RIGHT_Y)
	
	var dir = Vector2(right_x, right_y).angle()
	$Hand.rotation = dir
	if abs(dir) > PI/2.0 + 0.2:
		$Hand.scale.y = -1.0
	else:
		$Hand.scale.y = 1.0

	match current:
		STATE.IDLE:
			play_anim("idle")
		STATE.WALKING, STATE.DASHING:
			play_anim("move")
		
func play_anim(anim):

	if last_anim != anim:
		$AnimationPlayer.play("RESET")
		$AnimationPlayer.advance(0)
		$AnimationPlayer.play(anim)
		last_anim = anim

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
			if velocity.dot(dir) <= 0:
				eff_accel = REV_ACCEL
			
			LAST_DIR = dir
			velocity = velocity.move_toward(dir.normalized() * SPEED, eff_accel * delta)
		else:
			velocity = velocity.move_toward(Vector2.ZERO, DECEL * delta)
		
		if velocity.x > 0:
			$Sprites.scale.x = 1.0
		elif velocity.x < 0:
			$Sprites.scale.x = -1.0
			
		
		if (velocity.length() < 1.0):
			current = STATE.IDLE	
		else:
			current = STATE.WALKING
	move_and_slide()


func _on_dash_timer_timeout() -> void:
	if current == STATE.DASHING:
		current = STATE.WALKING
		$DashCooldown.set_timer(DASH_COOLDOWN)
		

func _on_dash_cooldown_timeout() -> void:
	can_dash = true
