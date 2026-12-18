extends Node2D

@export var dirn = 0.0
@export var bullet: Sprite2D
@export var input_dir: Vector2
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	print(input_dir)
	if(input_dir.length_squared() > 0.1):
		for enemy in get_tree().get_nodes_in_group("enemy"):
			var enemy_dir:Vector2 = enemy.global_position - global_position
			#print(enemy_dir)
			#rotation = enemy_dir.angle()
			
			if (abs(enemy_dir.angle() - dirn) <= PI/4.0):
				rotation = enemy_dir.angle()
				
			else:
				rotation = dirn
				
	else:
		rotation = 0
	
func shoot(bullet_dir: float):
	var new_bullet:Node2D = bullet.duplicate()
	new_bullet.show()
	new_bullet.scale = Vector2(4,4)
	new_bullet.global_position = $Shoot.global_position
	new_bullet.rotation = bullet_dir
	new_bullet.clr()
	new_bullet.set_monitoring()
	get_tree().root.add_child(new_bullet)
	new_bullet.velocity = Vector2.from_angle(bullet_dir)
