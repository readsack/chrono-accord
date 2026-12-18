extends Sprite2D

var velocity: Vector2 = Vector2.ZERO
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	
var max_pts = 20

func _process(delta) -> void:
	global_position += velocity * 1500 * delta
	$Line2D.add_point(global_position)
	if $Line2D.get_point_count() > max_pts:
		$Line2D.remove_point(0)


func clr():
	$Line2D.clear_points()
	

	
func set_monitoring() -> void:
	$Area2D.monitoring = true

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		queue_free()
