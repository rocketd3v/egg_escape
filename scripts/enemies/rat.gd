extends Area2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@export var direction: int = 1
@onready var hurt_particles: CPUParticles2D = $hurt_particles
@onready var death_particles: CPUParticles2D = $death_particles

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
		global.hurt_player.emit(1)

func take_damage(damage: int) -> void:
	print("rat took damage: ", damage)
	health -= damage
	hurt_particles.emitting = true
	
	if health < 1:
		alive = false
		global.score += 1
		if global.health < 10:
			global.health += 1
		print("rat killed, +1 score: ", global.score)
		death_particles.emitting = true
		await get_tree().create_timer(1).timeout
		queue_free()
