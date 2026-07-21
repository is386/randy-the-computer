class_name DeadState
extends RandyState

func get_state_id() -> int:
	return Type.DEAD


func enter() -> void:
	_randy.sprite.play("dead")
