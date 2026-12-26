extends Node

# variables
var score = 0
var health = 3
var level = 1
var loading_level = false
var player = null
var weapons = {
	"none": 0
}
var current_weapon = "none"
var player_direction = 1

# signals
signal hurt_player
signal next_level
