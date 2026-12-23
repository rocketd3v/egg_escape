extends CollisionShape2D

signal player_left(body)


func _on_level_boundary_body_exited(body: Node2D) -> void:
	emit_signal("player_left", body)
