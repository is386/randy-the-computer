class_name RandyState
extends State

enum Type { HAPPY, OVERHEATING, FREEZING, VIRUS, UPDATE, DEAD }

var _randy: Randy


func _ready() -> void:
	_randy = owner as Randy
