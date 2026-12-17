extends ColorRect

@export var mat: ShaderMaterial
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	material.set_shader_parameter("desaturation", clampf(1.0 - TimeManager.time_factor, 0.0, 0.4))
