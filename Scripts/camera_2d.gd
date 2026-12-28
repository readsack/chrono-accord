extends Camera2D

@export var RANDOM_STRENGTH: float = 10.0
@export var SHAKE_FADE: float = 1.0

var rng = RandomNumberGenerator.new()
var shake_strength:float = 0.0
var shake_fade = 0.0

func trigger_strength(strength = RANDOM_STRENGTH, fade = SHAKE_FADE):
	shake_strength = strength
	shake_fade = fade
	
func _process(delta: float) -> void:
	if shake_strength > 0:
		shake_strength = lerpf(shake_strength, 0, shake_fade * delta)
		offset = random_offset()

func random_offset():
	return Vector2(rng.randf_range(-shake_strength, shake_strength), rng.randf_range(-shake_strength, shake_strength))
