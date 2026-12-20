extends Area2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

const speed = 200
var direction = 1

signal hurt_player(body)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every	 frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.x += direction * speed * delta


func _on_timer_timeout() -> void:
	direction *= -1 # switches direction
	animated_sprite_2d.flip_h  = !animated_sprite_2d.flip_h # visually changes the animation direction


func _on_body_entered(body: Node2D) -> void:
	if body.name == "player" and body.alive:
		emit_signal("hurt_player", body)
		print(body.name)
