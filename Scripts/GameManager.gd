extends Node

# Game Settings
var game_settings : GameSettings

# Game State
var curr_stage_nbr := 0
var players : Array[Player]

"""
Takes a `GameSettings` class instance and load the game accordingly
"""
func load_game(game_settings : GameSettings):
	self.game_settings = game_settings
	return

# Events

func on_stage_end():
	return
