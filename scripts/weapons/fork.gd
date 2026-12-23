extends Node2D
var picked_up = false

func pick_up():
	pass
	
func slash() -> void:
	pass
	

func _on_tree_entered() -> void:
	if Input.is_action_pressed("jump"):
		pass
