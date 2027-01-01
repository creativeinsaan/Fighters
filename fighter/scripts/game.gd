extends Node2D

@onready var healthbar_1: Control = $healthbar1
@onready var healthbar_2: Control = $healthbar2
@onready var player_1: CharacterBody2D = $players/player_1
@onready var player_2: CharacterBody2D = $players/player_2
@onready var dead_label: Label = $dead

var game_over := false

func _ready() -> void:
	player_1.health_changed.connect(healthbar_1.refresh)
	player_2.health_changed.connect(healthbar_2.refresh)
	player_1.ded.connect(_on_game_over.bind("MUNDA PUNJABI, PEETE NAIN SHARAABI"))
	player_2.ded.connect(_on_game_over.bind("DIL LAEGYI KUDI GUJURAT DI"))

func _on_game_over(winner_text: String) -> void:
	if game_over:
		return
	game_over = true

	dead_label.text = winner_text + "\nPress R to restart"

	player_1.set_physics_process(false)
	player_2.set_physics_process(false)

func _unhandled_input(event: InputEvent) -> void:
	if game_over and event.is_action_pressed("restart"):
		get_tree().reload_current_scene()
