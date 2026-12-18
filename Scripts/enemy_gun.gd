extends Node2D

@export var bullet:Node2D

@export var target: Vector2
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	rotation = (target - global_position).angle()

func shoot(bullet_dir: float):
	var new_bullet:Node2D = bullet.duplicate()
	new_bullet.show()
	new_bullet.scale = Vector2(4,4)
	new_bullet.global_position = $Shoot.global_position
	new_bullet.rotation = bullet_dir
	new_bullet.set_monitoring()
	new_bullet.clr()
	get_tree().root.add_child(new_bullet)
	new_bullet.velocity = Vector2.from_angle(bullet_dir)
