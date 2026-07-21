class_name HappyState
extends RandyState

func get_state_id() -> int:
	return Type.HAPPY


func enter() -> void:
	_randy.heat = 0
	_randy.can_random = false

	_randy.heat_timer.start()
	_randy.random_timer.start()

	_randy.sprite.play("happy")


func process(_delta: float) -> int:
	if _randy.heat >= 2:
		return Type.OVERHEATING

	if _randy.heat <= -2:
		return Type.FREEZING

	if not _randy.can_random:
		return NO_TRANSITION

	var num = randi_range(1, 5)
	if num == 4:
		return Type.VIRUS
	elif num == 5:
		return Type.UPDATE

	_randy.can_random = false
	return NO_TRANSITION
