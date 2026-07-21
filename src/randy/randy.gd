class_name Randy
extends Node2D

const MAX_HEAT = 4

@onready var heat_timer: Timer = $HeatTimer
@onready var death_timer: Timer = $DeathTimer
@onready var random_timer: Timer = $RandomTimer
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var state_machine: StateMachine = $StateMachine

var heat = 0
var can_random = false


func _ready() -> void:
	heat_timer.timeout.connect(_on_heat_timer_timeout)
	random_timer.timeout.connect(_on_random_timer_timeout)
	death_timer.timeout.connect(_on_death_timer_timeout)
	SignalBus.cooled.connect(_on_cooled)
	state_machine.init()


func _process(delta: float) -> void:
	state_machine.process(delta)


func _on_heat_timer_timeout() -> void:
	_add_heat(1)


func _on_random_timer_timeout() -> void:
	can_random = true


func _on_cooled() -> void:
	if heat >= 2:
		heat = 0
		return
	_add_heat(-1)


func _on_death_timer_timeout() -> void:
	state_machine.change_state_by_id(RandyState.Type.DEAD)


func _add_heat(amount: int) -> void:
	heat = clamp(heat + amount, -MAX_HEAT, MAX_HEAT)
