extends Node

var time_factor: float = 0.1

const MIN_TIME_FACTOR: float = 0.05
const MAX_TIME_FACTOR: float = 1.0

func _process(delta: float) -> void:
	time_factor = move_toward(
		time_factor,
		MIN_TIME_FACTOR,
		3.0 * delta
	)
