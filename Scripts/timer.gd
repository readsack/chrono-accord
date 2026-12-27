extends Node2D

var TIMER = 0

signal timeout

func set_timer(time: float):
	TIMER = time

func _process(delta: float) -> void:
	if TIMER > 0:
		TIMER -= delta
		if(TIMER <= 0):
			TIMER = 0
			timeout.emit()
