extends CharacterBody2D

var punching := false
const SPEED = 120
const JUMP_VELOCITY = -300.0
var girl_health := 200
var hurt := false

@onready var boy: AnimatedSprite2D = $AnimatedSprite2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var deadlabel: Label = %dead

func _physics_process(delta: float) -> void:
	var direction := Input.get_axis("2_left", "2_right")
	if not is_on_floor():
		velocity += get_gravity() * delta
	elif not punching and not hurt:
		if direction:
			boy.play("walk")
		else:
			boy.play("idle")

	# Handle jump.
	if Input.is_action_just_pressed("2_jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	
	if direction < 0:
		boy.flip_h = false
	elif direction > 0:
		boy.flip_h = true
		
	if Input.is_action_just_pressed("2_punch"):
		punching = true
		animation_player.play("punch")
		boy.play("punch")
	
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()


func _on_animated_sprite_2d_animation_finished() -> void:
	punching = false


func _on_punch_body_entered(body: Node2D) -> void:
	audio_stream_player_2d.play()
	if girl_health:
		girl_health -= 10
	else:
		deadlabel.text = "HARYANVI FOR THE WIN"
	print("girl's health = ", girl_health)
