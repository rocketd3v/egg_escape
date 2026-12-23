extends Area2D

func _on_body_entered(_body: Node2D) -> void:
	global.level = 2 # sets the level manually as i want to use secret levels, e.g 2.1, which would be complicated otherwise
	global.next_level.emit()
