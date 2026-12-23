extends Node2D
@onready var main: Node2D = $"."

func _ready() -> void:
	load_level()

# delete everything inside
func clear_node() -> void:
	var children = main.get_children()
	if children:
		for child in children:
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
