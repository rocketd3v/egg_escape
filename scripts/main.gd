extends Node2D
@onready var scorelabel: Label = $HUD/score_panel/scorelabel
@onready var healthlabel: Label = $HUD/health_panel/healthlabel

var level: int = 1
var player_health = 3
var score: int = 0
var current_level_root: Node = null
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	current_level_root = get_node("levelroot")
	setup_level(current_level_root)
	$level_boundary.player_left.connect(_on_player_died)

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
			rat.hurt_player.connect(player_hurt)
	
	var shakers = levelroot.get_node_or_null("salt_shakers")
	if shakers:
		for shaker in shakers.get_children():
			shaker.collected.connect(increase_score)
				
func player_hurt(body):
	player_health -= 1
	healthlabel.text = "lives: %s" % player_health
	
	if player_health < 1:
		_on_player_died(body)
	else:
		body.player_hurt_anim()
			
func _on_player_died(body):
	body.die()
	await get_tree().create_timer(2.0).timeout
	player_health = 3
	score = score - 3
	healthlabel.text = "lives: %s" % player_health
	scorelabel.text = "Score: %s" % score
	call_deferred("load_level", level)

func increase_score() -> void:
	score += 1
	scorelabel.text = "Score: %s" % score
	print("Score increased:", score)
	
func exit_body_entered(body: Node2D) -> void:
	if body.name == "player":
		body.can_move = false
		level += 1
		call_deferred("load_level", level)
		print(level)
		
	
	
	
