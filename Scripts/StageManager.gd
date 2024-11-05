extends Node

# Stage configuration
var stage_settings : StageSettings

# Stage state
var player : Array[Player]

"""
Takes a `stageSettings` class instance and load the stage accordingly
"""
func load_stage(stage_settings: StageSettings, players : Array[Player]):
	self.stage_settings = stage_settings
	self.players = players
	return

# Events

func on_player_kill(killer_id: int, killed_id: int):
	return
