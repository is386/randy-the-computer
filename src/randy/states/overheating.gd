class_name OverheatingState
extends RandyState

func get_state_id() -> int:
	return Type.OVERHEATING


func enter() -> void:
	_randy.sprite.play("overheating")


func process(_delta: float) -> int:
	if _randy.heat < 2:
		return Type.HAPPY

	if _randy.heat >= _randy.MAX_HEAT:
		return Type.DEAD

	return NO_TRANSITION
