extends Node2D

@export var dirn = 0.0
var bullet_dir
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	for enemy in get_tree().get_nodes_in_group("enemy"):
		var enemy_dir:Vector2 = enemy.global_position - global_position
		#print(enemy_dir)
		#rotation = enemy_dir.angle()
		enemy_dir.angle()
		if (abs(enemy_dir.angle() - dirn) <= PI/5.0):
			rotation = enemy_dir.angle()
			bullet_dir = enemy_dir.angle()
		else:
			rotation = dirn
			bullet_dir = dirn
			
	
func shoot():
	var new_bullet:Node2D = $Bullet.duplicate()
	new_bullet.show()
	new_bullet.scale = Vector2(4,4)
	new_bullet.global_position = global_position
	new_bullet.rotation = bullet_dir
	get_tree().root.add_child(new_bullet)
	new_bullet.velocity = Vector2.from_angle(bullet_dir)
