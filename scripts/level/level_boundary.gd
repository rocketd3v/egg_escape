extends Area2D

signal player_left(body)

func _on_body_exited(body: Node2D) -> void:
	if body.name == "player" and global.loading_level == false:
		print("Exited: ", body.name, " at ", body.global_position)
		player_left.emit(body)
