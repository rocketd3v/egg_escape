extends Area2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var collected_sound: AudioStreamPlayer2D = $collected_sound
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D

func _on_body_entered(body: Node2D) -> void:
	if body.name == "player":
		collected_sound.play()
		animated_sprite_2d.animation = "collected"
		call_deferred("disable_collisions")
		global.score += 1
		print("score increased. new score: ", global.score)

func disable_collisions() -> void: # later on this could cause an error which disables collisions for other sprites, fix by adding a leading underscore
	collision_shape_2d.disabled = true
	
func _on_animated_sprite_2d_animation_finished() -> void:
	if animated_sprite_2d.animation == "collected":
		queue_free()
