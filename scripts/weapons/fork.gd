extends Area2D

var picked_up = false
var can_pick = false
var player = null

func pick_up():
	can_pick = false
	print("picked up fork")
	reparent(player)
	position = Vector2(50, 0)
	print("old rotation: ", rotation)
	rotation = 0 # i have no idea why but even though the old rotation says 0 when this line is enabled, it changes to 1.48898482322693, when you pick it up
	global.weapons.append("fork")
	picked_up = true
	can_pick = false
	print("weapons: ", global.weapons)
	
func slash() -> void:
	print("slash")
	
func _process(delta: float) -> void: # handle pickups here
	if Input.is_action_pressed("pick_up") and can_pick and !picked_up:
		pick_up()
	if Input.is_action_pressed("attack") and picked_up:
		slash()
		print(delta)

func _on_body_entered(body: Node2D) -> void:
	if body.name == "player":
		player = body
		can_pick = true

func _on_body_exited(body: Node2D) -> void:
	if body.name == "player":
		can_pick = false
		
		
