extends Area2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

var picked_up = false
var can_pick = false
var player = null
var can_attack = false
@export var enabled = false
var direction = 1

func pick_up():
	can_pick = false
	print("picked up fork")
	reparent(player)
	print("old rotation: ", rotation)
	position = Vector2(0, 0)
	rotation = 0 # i have no idea why but even though the old rotation says 0 when this line is enabled, it changes to 1.48898482322693, when you pick it up
	global.weapons.append("fork")
	global.current_weapon = "fork"
	picked_up = true
	can_pick = false
	print("weapons: ", global.weapons)
	
func slash() -> void:
	print("slash")
	animated_sprite_2d.play("attack")
	await animated_sprite_2d.animation_finished
	animated_sprite_2d.play("idle")
	
func _process(delta: float) -> void: # handle pickups here
	if Input.is_action_pressed("pick_up") and can_pick and !picked_up:
		pick_up()
	if enabled:
		direction = global.player_direction
		if abs(direction) > 0:
			var fork_x = direction * 50
			position = Vector2(fork_x, 0)
			animated_sprite_2d.flip_h = !animated_sprite_2d.flip_h
		
		visible = true
		can_attack = true
		if Input.is_action_just_pressed("attack") and can_attack:
			can_attack = false
			slash()
			await get_tree().create_timer(0.5).timeout
			print(delta)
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
		
		
