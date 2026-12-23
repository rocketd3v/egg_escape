extends Node2D

@onready var main: Node2D = $"."
@onready var boundary: Area2D = $level_boundary
var player = null

func _ready() -> void:
	load_level()
	boundary.player_left.connect(kill_player)

# delete everything inside
func clear_node():
	var children = main.get_children()
	if children:
		for child in children:
			if child.name != "level_boundary" and child.name != "player":
				child.queue_free()

# check the current level, and make a path for it
func load_level() -> void:
	clear_node()

	var level_path = "res://scenes/levels/level%s.tscn" % global.level
	var level_scene = load(level_path)
	
	if level_scene == null:
		print("level cant load: ", level_path)
		return
	
	var current_level_root = level_scene.instantiate()
	add_child(current_level_root)
	
	player = current_level_root.find_child("player", true, false)
	player.global_position = Vector2(70, 594)
	
	print(player)
	
func kill_player(_body: Node2D) -> void:
	print("killed player")
	player.die()
