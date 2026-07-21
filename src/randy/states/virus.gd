class_name VirusState
extends RandyState

func get_state_id() -> int:
	return Type.VIRUS


var _is_defended = false


func enter() -> void:
	SignalBus.defended.connect(_on_defended)
	_randy.death_timer.start()
	_randy.sprite.play("virus")


func exit() -> void:
	_randy.heat = 0
	_is_defended = false
	_randy.death_timer.stop()
	SignalBus.defended.disconnect(_on_defended)


func process(_delta: float) -> int:
	if _is_defended:
		return Type.HAPPY

	return NO_TRANSITION


func _on_defended() -> void:
	_is_defended = true
