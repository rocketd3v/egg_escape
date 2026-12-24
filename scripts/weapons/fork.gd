extends Area2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

var picked_up = false
var can_pick = false # can be picked up
var player = null # tracks who the player is, only needs to be done once
var can_attack = false 
var enabled = false # is true when the weapon in the player's hand is "fork"
var direction = 1
var attacking = false
var enemies = null

func pick_up():
	can_pick = false
	print("picked up fork")
	reparent(player)
	enemies = $"../../level_root/enemies"
	print("old rotation: ", rotation)
	position = Vector2(0, 0)
	global_rotation = 0 # i have no idea why but even though the old rotation says 0 when this line is enabled, it changes to 1.48898482322693, when you pick it up
	global.weapons.append("fork")
	global.current_weapon = "fork"
	picked_up = true
	print("weapons: ", global.weapons)
	
func slash() -> void:
	attacking = true
	animated_sprite_2d.play("attack")
	for area in get_overlapping_areas():
		if area.is_in_group("enemies"):
			area.take_damage()
	await animated_sprite_2d.animation_finished
	animated_sprite_2d.play("idle")
	attacking = false
	
func _process(_delta: float) -> void: # handle pickups here
	if picked_up:
		global_rotation = 0
	if Input.is_action_pressed("pick_up") and can_pick and !picked_up:
		pick_up()
	if enabled:
		direction = global.player_direction
		if abs(direction) > 0:
			var fork_x = direction * 50
			position = Vector2(fork_x, 0)
			animated_sprite_2d.flip_h = direction < 0
			
		visible = true
		can_attack = true
		if Input.is_action_just_pressed("attack") and can_attack:
			can_attack = false
			slash()
			await get_tree().create_timer(0.5).timeout
			can_attack = true
	if global.current_weapon != "fork":
		enabled = false
	else:
		if picked_up:
			enabled = true
		
	if !enabled and picked_up:
		visible = false
	
func _on_body_entered(body: Node2D) -> void:
	if body.name == "player":
		player = body
		can_pick = true

func _on_body_exited(body: Node2D) -> void:
	if body.name == "player":
		can_pick = false		
