extends Node

var game_settings : GameSettings = GameSettings.new()

func _on_add_player_button_pressed() -> void:
	GameManager.add_player(Player.new())


func _on_launch_game_button_pressed() -> void:
	GameManager.launch_game(game_settings)
