extends Control

@onready var health: ColorRect = $health

func refresh(current_health : int) -> void:
	health.scale.x = clampf((current_health/2.0), 0.0, 100.0)
