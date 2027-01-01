extends Control

@onready var whitebg: ColorRect = $whitebg
@onready var health: ColorRect = $health

func refresh(current_health : int) -> void:
	health.scale.x = (current_health/200)*30
