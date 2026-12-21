extends CharacterBody2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var jump_sound: AudioStreamPlayer2D = $jump_sound
@onready var death_sound: AudioStreamPlayer2D = $death_sound
@export var hurt_sound: AudioStreamPlayer2D

const SPEED = 240.0
const JUMP_VELOCITY = -400.0
var alive = true
var can_move = true
var hurt = false

func _physics_process(delta: float) -> void:
	
	if !alive:
		return
	
		
	# jumping
	if !hurt:
		if velocity.x > 1 or velocity.x < -1:
			animated_sprite_2d.animation = "walk"
		else:
			animated_sprite_2d.animation = "idle"
	
		
		
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if can_move:
		# Handle jump.
		if Input.is_action_just_pressed("jump") and is_on_floor():
			velocity.y = JUMP_VELOCITY
			jump_sound.play()

		# Get the input direction and handle the movement/deceleration.
		# As good practice, you should replace UI actions with custom gameplay actions.
		var direction := Input.get_axis("left", "right")
		if direction:
			velocity.x = direction * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)

		move_and_slide()
		
		if direction == 1:
			animated_sprite_2d.flip_h = false
		elif direction == -1:
			animated_sprite_2d.flip_h = true

func die() -> void:
	death_sound.play()
	animated_sprite_2d.animation = "dying"
	alive = false
	
func player_hurt_anim() -> void:
	hurt = true
	animated_sprite_2d.play("hit")
	hurt_sound.play()
	await animated_sprite_2d.animation_finished
	hurt = false
	
	
