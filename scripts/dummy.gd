extends Area2D

func take_damage(damage: int) -> void:
	print("dummy took damage: ", damage)
	var tween = create_tween()
	tween.tween_property(self, "rotation_degrees", -20, 0.5)
	tween.tween_property(self, "rotation_degrees", 0, 0.5)
