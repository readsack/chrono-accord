extends CharacterBody2D

@export var SPEED = 600.0
@export var ACCEL = 3000.0
@export var REV_ACCEL = 12600.0
@export var DECEL = 4200.0
@export var DASH_TIME:float = 0.2
@export var DASH_SPEED = 1200.0
@export var DASH_COOLDOWN = 1.0

@export var head_back: Texture2D
@export var body_back: Texture2D
@export var head: Texture2D
@export var body: Texture2D

@export var TRAIL_TIME = 0.3


var can_dash = true
var LAST_DIR = Vector2.RIGHT
enum STATE{IDLE, WALKING, DASHING, KB}

var current = STATE.IDLE
var last_anim = "idle"
var drawing_trail = false

func setup_trails():
	$TrailTimer.set_timer(TRAIL_TIME)
	$Line2D.modulate.a = 1.0
	$Line2D2.modulate.a = 1.0
	$Line2D.add_point($TrailPoints/Node2D.global_position)
	$Line2D2.add_point($TrailPoints/Node2D2.global_position)
	
	drawing_trail = true
			

func _ready() -> void:
	$AnimationPlayer.play('idle')

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("dash") and can_dash:
		$DashTimer.set_timer(DASH_TIME)
		current = STATE.DASHING
		velocity = LAST_DIR * DASH_SPEED
		can_dash = false
		setup_trails()
	
	
func _process(delta: float) -> void:
	var right_x = Input.get_joy_axis(0, JOY_AXIS_RIGHT_X)
	var right_y = Input.get_joy_axis(0, JOY_AXIS_RIGHT_Y)
	
	
	if Input.is_action_pressed("shoot"):
		var shot = $Hand/Gun.shoot()
		if shot:
			$Camera2D.trigger_strength($Hand/Gun.SHAKE_STRENGTH, $Hand/Gun.SHAKE_FADE)
	
	var dir = Vector2(right_x, right_y)
	$Camera2D.position = dir.normalized() * dir.length() * 10.0
	if dir == Vector2.ZERO:
		$Camera2D.position = Vector2(0,0)
	$Hand.rotation = dir.angle()
	if abs(dir.angle()) > PI/2.0 + 0.2:
		$Hand.scale.y = -1.0
	else:
		$Hand.scale.y = 1.0

	match current:
		STATE.IDLE:
			play_anim("idle")
		STATE.WALKING, STATE.DASHING:
			if abs(velocity.x) >= abs(velocity.y):
				play_anim("move")
			elif velocity.y < 0:
				play_anim("move_vert")
			else:
				play_anim("move_down")
		
		
func fade_out(line):
	var tween := create_tween()
	tween.tween_property(line, "modulate:a", 0.0, 0.4)
	tween.tween_callback(line.clear_points)

func play_anim(anim):

	if last_anim != anim:
		$AnimationPlayer.play("RESET")
		$AnimationPlayer.advance(0)
		$AnimationPlayer.play(anim)
		last_anim = anim

func _physics_process(delta: float) -> void:
	var dir_y = Input.get_axis("left-joy-up", "left-joy-down")
	var dir_x = Input.get_axis("left-joy-left", "left-joy-right")
	var dir = Vector2(dir_x, dir_y).limit_length(1.0)
	
	
	if drawing_trail:
		$Line2D.add_point($TrailPoints/Node2D.global_position)
		$Line2D2.add_point($TrailPoints/Node2D2.global_position)
	
	if current == STATE.KB:
		pass
	elif current == STATE.DASHING:
		velocity = LAST_DIR * DASH_SPEED
	else:

		if dir != Vector2.ZERO:
			var eff_accel = ACCEL
			if velocity.dot(dir) <= 0:
				eff_accel = REV_ACCEL
			
			LAST_DIR = dir.normalized()
			velocity = velocity.move_toward(dir.normalized() * SPEED, eff_accel * delta)
		else:
			velocity = velocity.move_toward(Vector2.ZERO, DECEL * delta)
		

		
		if velocity.x > 0:
			$Sprites.scale.x = 1.0
		elif velocity.x < 0:
			$Sprites.scale.x = -1.0

		if velocity.y < 0:
			$Sprites/Sprite2D.texture = head_back
			$Sprites/Sprite2D2.texture = body_back
		elif velocity.y > 0:
			$Sprites/Sprite2D.texture = head
			$Sprites/Sprite2D2.texture = body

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


func _on_trail_timer_timeout() -> void:
	drawing_trail = false
	fade_out($Line2D)
	fade_out($Line2D2)
