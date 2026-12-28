extends Sprite2D


var velocity = Vector2.ZERO

func shoot(dir:Vector2, bullet_speed, damage):
	rotation = dir.angle()
	velocity = dir.normalized() * bullet_speed

func _process(delta: float) -> void:
	global_position += velocity * delta
