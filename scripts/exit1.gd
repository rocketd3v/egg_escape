extends Area2D

signal next_level

func _on_body_entered(body: Node2D) -> void:
	global.level = 2
	next_level.emit()
