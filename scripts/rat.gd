extends Area2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@export var direction: int = 1

const speed = 200
var health = 5
var alive = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if alive:
		position.x += direction * speed * delta


func _on_timer_timeout() -> void:
	direction *= -1 # switches direction
	animated_sprite_2d.flip_h  = !animated_sprite_2d.flip_h # visually changes the animation direction


func _on_body_entered(body: Node2D) -> void:
	if body.name == "player" and body.alive:
		global.hurt_player.emit()

func take_damage() -> void:
	print("rat took damage")
	health  -= 1
	
	if health < 1:
		alive = false
		global.score += 3
		print("rat killed, +3 score: ", global.score)
		queue_free()
