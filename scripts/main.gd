extends Node2D

var level: int = 1
var current_level_root: Node = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	current_level_root = get_node("levelroot")
	setup_level(current_level_root)

func load_level(level_num: int) -> void:
	if current_level_root:
		current_level_root.queue_free()
		
	var level_path = "res://scenes/levels/level%s.tscn" % level_num
	current_level_root = load(level_path).instantiate()
	add_child(current_level_root) 
	current_level_root.name = "levelroot"
	setup_level(current_level_root)
	

func setup_level(levelroot: Node) -> void:
	var exit = levelroot.get_node_or_null("exit")
	if exit:
		exit.body_entered.connect(exit_body_entered)
	
	var rats = levelroot.get_node_or_null("rats")
	if rats:
		for rat in rats.get_children():
			print(rat.name, rat.get_script())
			#rat.hurt_player.connect(player_hurt)
	
	var shakers = levelroot.get_node_or_null("salt_shakers")
	if shakers:
		for shaker in shakers.get_children():
			pass
			# shaker.collected.connect(increase_score)
				
	
func exit_body_entered(body: Node2D) -> void:
	if body.name == "player":
		body.can_move = false
		level += 1
		call_deferred("load_level", level)
		print(level)
		
	
	
	
