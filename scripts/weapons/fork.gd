extends Area2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

var player = null # tracks who the player is, only needs to be done once
var can_attack = true 
var enabled = false # is true when the weapon in the player's hand is "fork"
var direction = 1
var attacking = false
var enemies = null

func _ready() -> void:
	global.next_level.connect(get_enemies)
	print("Fork ready")
	
	
func get_enemies() -> void:
	enemies = $"../../level_root/enemies"
	print(enemies)
	
func slash() -> void:
	can_attack = false
	attacking = true
	animated_sprite_2d.play("attack")
	if enemies:
		for enemy in enemies.get_children():
			if get_overlapping_areas().has(enemy):
				enemy.take_damage(1)
		
	await animated_sprite_2d.animation_finished
	animated_sprite_2d.play("idle")
	attacking = false
	can_attack = true
	
func _process(_delta: float) -> void: # handle pickups here
	global_rotation = 0
	if enabled:
		direction = global.player_direction
		if abs(direction) > 0:
			var fork_x = direction * 100
			position = Vector2(fork_x, -60)
			animated_sprite_2d.flip_h = direction < 0
			
		visible = true
		
		if Input.is_action_just_pressed("attack") and can_attack:
			slash()
			
	if global.current_weapon != "fork":
		enabled = false
	else:
			enabled = true
		
	if !enabled:
		visible = false
