extends Area2D

signal player_left(body)

func _on_body_exited(body: Node2D) -> void:
	player_left.emit(body)
