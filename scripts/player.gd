extends CharacterBody2D
@onready var jump_sound: AudioStreamPlayer2D = $jump_sound
@onready var death_sound: AudioStreamPlayer2D = $death_sound
@onready var hurt_sound: AudioStreamPlayer2D = $hurt_sound
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var walking_particles: CPUParticles2D = $"walking particles"

const SPEED = 250.0
const JUMP_VELOCITY = -400.0
var alive: bool = true
var can_move: bool = true
var hurt: bool = false
var wall_direction: float = 0.0
var can_move_horizontally: bool = true
var walking_particles_direction = null
var enemies = null
var weapon_switching = false
var dash_velocity = null
var last_direction = 1
var dashing = false
var damageable = true

func _ready() -> void:
	global.hurt_player.connect(player_hurt)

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
	if Input.is_action_just_pressed("dash") and !dashing:
		damageable = false
		dashing = true
		dash_velocity = 600
		await get_tree().create_timer(0.3).timeout
		dashing = false
		damageable = true
		dash_velocity = 0
	move_and_slide()

	if can_move:
		if Input.is_action_pressed("switch weapon") and !weapon_switching:
			switch_weapon()
		if Input.is_action_just_pressed("jump") and is_on_floor():
			velocity.y = JUMP_VELOCITY
			jump_sound.play()
		if is_on_wall():
			if Input.is_action_pressed("jump"):
				wall_direction = get_wall_normal().x
				wall_jump()
			else:
				velocity.y = 100
				
		global.player_direction = Input.get_axis("left", "right")
		if global.player_direction:
			last_direction = global.player_direction
			
		if can_move_horizontally:
			if dashing:
				velocity.x = 600 * last_direction
			elif global.player_direction:
				velocity.x = global.player_direction * SPEED
				walking_particles_direction = global.player_direction
				walk_particles()
			else:
				velocity.x = move_toward(velocity.x, 0, SPEED)
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
			
		
		if global.player_direction == 1:
			animated_sprite_2d.flip_h = false
		elif global.player_direction == -1:
			animated_sprite_2d.flip_h = true

func die() -> void:
	death_sound.play()
	animated_sprite_2d.animation = "dying"
	alive = false
	await get_tree().create_timer(1.5).timeout
	position = Vector2(70, 594)
	alive = true
	global.health = 10
	global.score -= 3
	
func player_hurt(damage) -> void:
	if damageable:
		global.health -= damage
		
		if global.health > 0:
			hurt = true
			animated_sprite_2d.play("hit")
			hurt_sound.play()
			await animated_sprite_2d.animation_finished
			hurt = false
		else:
			die()

func wall_jump() -> void:
	can_move_horizontally = false

	velocity.y = JUMP_VELOCITY
	velocity.x = wall_direction * 700 # makes the player move in the opposite direction of the wall by 1500 pixels on the x axis
	jump_sound.play()

	await get_tree().create_timer(0.1).timeout
	can_move_horizontally = true
	
func walk_particles() -> void:
	if is_on_floor():
		walking_particles.position = Vector2(walking_particles_direction, 40)
		walking_particles.emitting = true
	else:
		walking_particles.emitting = false

func switch_weapon() -> void:
	var weapon_amount =  global.weapons.size()
	weapon_switching = true
	var weapon_num = global.weapons[global.current_weapon]
	if weapon_num == weapon_amount - 1:
		weapon_num = 0
	else:
		weapon_num += 1
	global.current_weapon = global.weapons.keys()[weapon_num]
	await get_tree().create_timer(0.3).timeout
	weapon_switching = false
	
