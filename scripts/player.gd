extends CharacterBody2D
@onready var jump_sound: AudioStreamPlayer2D = $jump_sound
@onready var death_sound: AudioStreamPlayer2D = $death_sound
@onready var hurt_sound: AudioStreamPlayer2D = $hurt_sound
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

const SPEED = 240.0
const JUMP_VELOCITY = -400.0
var alive = true
var can_move = true
var hurt = false
var wall_direction: float = 0.0

func _physics_process(delta: float) -> void:
	if !alive: # makes the player unable to move when dead
		return
		
	if !hurt: # so that the idle / walk animations do not interrupt hurt animation
		if abs(velocity.x) > 1:
			animated_sprite_2d.play("walk")
		else:
			animated_sprite_2d.play("idle")
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	move_and_slide()

	if can_move:
		# Handle jump.
		if Input.is_action_pressed("jump") and is_on_floor():
			velocity.y = JUMP_VELOCITY
			jump_sound.play()
		if is_on_wall():
			if Input.is_action_pressed("jump"):
				wall_direction = get_wall_normal().x
				wall_jump()
				await get_tree().create_timer(2.0).timeout
			else:
				velocity.y = 100

		var direction := Input.get_axis("left", "right")
		if direction:
			velocity.x = direction * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)

		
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

func wall_jump() -> void:
	velocity.y = JUMP_VELOCITY
	print("wall jump")
	print(wall_direction)
	velocity.x = wall_direction * 1500
	jump_sound.play()
