class_name UpdateState
extends RandyState

func get_state_id() -> int:
	return Type.UPDATE


var _is_updated = false


func enter() -> void:
	SignalBus.updated.connect(_on_updated)
	_randy.death_timer.start()
	_randy.sprite.play("update")


func exit() -> void:
	_randy.heat = 0
	_is_updated = false
	_randy.death_timer.stop()
	SignalBus.updated.disconnect(_on_updated)


func process(_delta: float) -> int:
	if _is_updated:
		return Type.HAPPY

	return NO_TRANSITION


func _on_updated() -> void:
	_is_updated = true
