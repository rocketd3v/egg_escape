extends Area2D

const lift_force = 100
var touching_player = false
var player = null

func _on_body_entered(body: Node2D) -> void:
	if body.name == "player":
		player = body
		touching_player = true
		
func _on_body_exited(body: Node2D) -> void:
	if body.name == "player":
		touching_player = false

func _physics_process(_delta: float) -> void:
	if touching_player:
		player.velocity.y = -lift_force
	
	
