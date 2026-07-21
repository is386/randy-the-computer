class_name FreezingState
extends RandyState

func get_state_id() -> int:
	return Type.FREEZING


func enter() -> void:
	_randy.sprite.play("freezing")


func process(_delta: float) -> int:
	if _randy.heat > -2:
		return Type.HAPPY

	if _randy.heat <= -_randy.MAX_HEAT:
		return Type.DEAD

	return NO_TRANSITION
