extends Area2D

var player = null
# check distance
# make vector path (displacement) to player
# go there
# damage player if touching player
# take with take_damage() function
# drop spray can on death

func _ready() -> void:
	player = global.player
	await await get_tree().create_timer(0.1).timeout
	goto_player()

func goto_player() -> void:
	var displacement = player.global_position - global_position
