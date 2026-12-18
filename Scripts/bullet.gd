extends Sprite2D

var velocity: Vector2 = Vector2.ZERO
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

var max_pts = 25

func _process(delta) -> void:
	global_position += velocity * 1500 * delta
	$Line2D.add_point(global_position)
	if $Line2D.get_point_count() > max_pts:
		$Line2D.remove_point(0)

	
func set_monitoring() -> void:
	$Area2D.monitoring = true
	

func clr():
	$Line2D.clear_points()
	


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemy") && visible:
		body.apply_kb(300.0, velocity.normalized())
		queue_free()
