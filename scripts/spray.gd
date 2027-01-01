extends Area2D

@onready var spray_particles: CPUParticles2D = $CPUParticles2D

var player = null # tracks who the player is, only needs to be done once
var can_attack = true 
var enabled = false # is true when the weapon in the player's hand is "fork"
var direction = 1
var attacking = false
var spray_particles_direction = null

func attack() -> void:
	can_attack = false
	attacking = true
	#animated_sprite_2d.play("attack")
	spray_particles.emitting = true
	spray_particles_direction = global.player_direction
	spray_particles.gravity = abs(spray_particles.gravity) * direction
	if global.enemies:
		for enemy in global.enemies.get_children():
			if get_overlapping_areas().has(enemy):
				enemy.take_damage(1)
	#await animated_sprite_2d.animation_finished
	#animated_sprite_2d.play("idle")
	attacking = false
	can_attack = true
	
func _process(_delta: float) -> void: # handle pickups here
	global_rotation = 0
	if enabled:
		if global.player_direction != 0:
			direction = global.player_direction
		if abs(direction) > 0:
			var fork_x = direction * 62
			position = Vector2(fork_x, 38)
			#animated_sprite_2d.flip_h = direction < 0
			
		visible = true
		
		if Input.is_action_just_pressed("attack") and can_attack:
			attack()
	else:
		visible = false
	if global.current_weapon == "spray":
		enabled = true
	else:
		enabled = false
