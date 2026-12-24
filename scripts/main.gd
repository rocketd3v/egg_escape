extends Node2D

@onready var main: Node2D = $"."
@onready var boundary: Area2D = $level_boundary

var player = null

func _ready() -> void:
	load_level()
	boundary.player_left.connect(kill_player)
	global.next_level.connect(load_level)

# delete everything inside
func clear_node():
	var children = main.get_children()
	if children:
		for child in children:
			if child.name != "level_boundary" and child.name != "player":
				child.queue_free()

# check the current level, and make a path for it
func load_level() -> void:
	print("load_level called")
	global.loading_level = true
	clear_node()
	var level = global.level
	await get_tree().create_timer(0.1).timeout
	
	var level_path = "res://scenes/levels/level%s.tscn" % level
	var level_scene = load(level_path)
	
	if level_scene == null:
		print("level cant load: ", level_path)
		return
	
	var current_level_root = level_scene.instantiate()
	add_child.call_deferred(current_level_root) # doesn't call the function instantly, godot errors said use this.
	
	player = get_node("player")
	player.enemies = current_level_root.get_node("enemies")
	player.global_position = Vector2(70, 594)
	
	print(player)
	await get_tree().create_timer(0.2).timeout
	global.loading_level = false
	
func kill_player(_body: Node2D) -> void:
	if global.loading_level == false:
		print("killed player")
		player.die()
		global.score -= 3
