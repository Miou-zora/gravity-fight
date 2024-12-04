extends Node


var StatsContainer := preload("res://Prefabs/StatsContainer.tscn")
@onready var MainStatsContainer: HBoxContainer = $CanvasLayer/MarginContainer/MainStatsContainer

func _ready() -> void:
	var players = GameManager.players

	for player in players:
		spawn_player(player.device_id, player.player_id)
	set_winner_display()
	display_stats()

func set_winner_display():
	var winner_text: String = ""

	if GameManager.game_winner == null:
		winner_text = "It's a Tie"
	else:
		winner_text = "Player %o won the game !" % GameManager.game_winner.player_id
	$CanvasLayer/WonLabel.text = winner_text

func spawn_player(device: int, player_id: int) -> void:
	var player_instance = load("res://Prefabs/Player.tscn").instantiate()

	add_child(player_instance)
	player_instance.set_device_id(device)
	player_instance.set_player_id(player_id)
	player_instance.position = $SpawnPoint.position

func display_stats():
	for player in GameManager.players:
		var stats_container = StatsContainer.instantiate( )

		stats_container.set_stats_with_player(player)
		MainStatsContainer.add_child(stats_container)

func _on_go_to_main_menu_timer_timeout() -> void:
	GameManager.load_main_menu()

func _on_go_to_main_menu_pressed() -> void:
	GameManager.load_main_menu()
