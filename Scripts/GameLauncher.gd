extends Node

var game_settings : GameSettings
@export var menu_pages: Array[Node]
var curr_page_index := 0

func _ready() -> void:
	game_settings = GameSettings.new()
	Input.joy_connection_changed.connect(_on_joy_connection_changed)

func _on_add_player_button_pressed() -> void:
	GameManager.add_player(Player.new())

func _on_launch_game_button_pressed() -> void:
	GameManager.launch_game(game_settings)

func _on_joy_connection_changed(device: int, connected: bool) -> void:
	if connected:
		var player = Player.new()
		player.device_id = device

		print("Joypad connected")
		GameManager.add_player(player)
	else:
		print("Joypad disconnected")

func _on_next_button_pressed() -> void:
	assert(curr_page_index < len(menu_pages) - 1, "No next page")
	menu_pages[curr_page_index].hide()
	curr_page_index += 1
	menu_pages[curr_page_index].show()

func _on_back_button_pressed() -> void:
	assert(curr_page_index > 0, "No previous page")
	menu_pages[curr_page_index].hide()
	curr_page_index -= 1
	menu_pages[curr_page_index].show()
