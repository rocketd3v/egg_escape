extends Area2D

var player = null
var velocity = Vector2.ZERO
var health = 7
var alive = true

func _ready() -> void:
	player = global.player
	goto_player()

func goto_player() -> void:
	while alive:
		await get_tree().create_timer(1).timeout
		var direction = global_position.direction_to(player.global_position)
		velocity = direction * 100
		await get_tree().create_timer(2).timeout
		velocity = Vector2.ZERO

func _physics_process(delta: float) -> void:
	position += velocity * delta
func take_damage(damage) -> void:
	health -= damage
	print("spider took ", damage, " damage")
	
	if 1 > health:
		alive = false
		global.score += 3
		global.health += 1
		queue_free()

func _on_body_entered(body: Node2D) -> void:
	if body.name == "player" and body.alive:
		global.hurt_player.emit(3)
