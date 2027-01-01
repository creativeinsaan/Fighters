extends CharacterBody2D

var punching := false
const SPEED = 120
const JUMP_VELOCITY = -300.0
var health := 200
var hurt := false

@onready var girl: AnimatedSprite2D = $AnimatedSprite2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var deadlabel: Label = %dead

signal health_changed(new_health: int)
signal ded

func _physics_process(delta: float) -> void:
	var direction := Input.get_axis("1_left", "1_right")
	if not is_on_floor():
		velocity += get_gravity() * delta
	elif not punching and not hurt:
		if direction:
			girl.play("walk")
		else:
			girl.play("idle")

	# Handle jump.
	if Input.is_action_just_pressed("1_jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		girl.play("jump")
	
	if Input.is_action_just_pressed("1_punch"):
		punching = true
		animation_player.play("punch")
		girl.play("punch")
	
	if direction > 0:
		girl.flip_h = false
	elif direction < 0:
		girl.flip_h = true
	
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	

	move_and_slide()


func _on_animated_sprite_2d_animation_finished() -> void:
	punching = false
	hurt = false


func _on_punch_body_entered(body: Node2D) -> void:
	if body.has_method("take_damage"):
		audio_stream_player_2d.play()
		body.take_damage(10)

func take_damage(amount: int) -> void:
	hurt = true
	health = max(health - amount, 0)
	health_changed.emit(health)
	girl.play("hurt")
	if health == 0:
		ded.emit()
