extends Sprite2D

@export var DAMAGE = 10.0
@export var FIRING_SPEED = 0.3
@export var BULLET:PackedScene
@export var BULLET_SPEED = 300.0
@export var SHAKE_STRENGTH = 5.0
@export var SHAKE_FADE = 30.0
var can_shoot = true

func shoot() -> bool:
	if can_shoot:
		print("shot")
		var bullet := BULLET.instantiate()
		bullet.global_position = $Muzzle.global_position
		bullet.shoot(Vector2.from_angle(global_rotation), BULLET_SPEED, DAMAGE)
		get_tree().root.add_child(bullet)
		can_shoot = false
		$ShootTimer.set_timer(FIRING_SPEED)
		return true
	else:
		return false
		

func _on_shoot_timer_timeout() -> void:
	can_shoot = true
