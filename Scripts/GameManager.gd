extends Node

# Stages scenes
var stage_scenes := ["res://Scenes/GameScene.tscn"]
var game_end_scene := "res://Scenes/GameEndScene.tscn"

# Game Settings
var game_settings : GameSettings

# Game State
var curr_stage_nbr := 0
var players : Array[Player]

func _ready():
	randomize()

"""
Takes a `GameSettings` class instance and load the game accordingly
"""
func load_game(game_settings : GameSettings):
	self.game_settings = game_settings
	var stage_scene_index := randi_range(0, len(stage_scenes) - 1)
	load(stage_scenes[stage_scene_index]) # The settings are loaded by the StageManager when the scene is loaded
	return

func load_end_game():
	load(game_end_scene)
	return

func get_random_index(list: Array):
	var random_index := 0

	random_index = randi_range(0, len(list))
	return random_index

# Events

func on_stage_end():
	curr_stage_nbr += 1
	match game_settings.game_end_condition:
		game_settings.GameEndCondition.FIXED_STAGES:
			if curr_stage_nbr >= game_settings.stages_limit:
				load_end_game()
				return
		game_settings.GameEndCondition.SCORE_BASED:
			for player in players:
				if player.score >= game_settings.score_limit:
					load_end_game()
					return
	var stage_scene_index := randi_range(0, len(stage_scenes) - 1)
	load(stage_scenes[stage_scene_index])
	return
