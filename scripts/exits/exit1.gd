extends Area2D

func _on_body_entered(_body: Node2D) -> void:
	global.level = 2
	global.next_level.emit()
