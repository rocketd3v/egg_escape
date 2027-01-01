extends Node

# variables
var score = 0
var health = 10
var level = 0
var loading_level = false
var player = null
var enemies = null
var weapons = {
	"none": 0,
	"spray": 1,
	"fork": 2,
}
var current_weapon = "none"
var player_direction = 1

# signals
signal hurt_player()
signal next_level
