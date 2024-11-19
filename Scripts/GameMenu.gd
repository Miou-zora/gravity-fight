extends CanvasLayer

enum TimeType { TIME_LIMIT, TIME_ELAPSED }

@onready var stopwatch := $StopwatchStageTimer
var time: int = 0
var time_type := TimeType.TIME_ELAPSED

func _on_start_stage(start_time: int, new_time_type: TimeType) -> void:
	time = start_time
	self.time_type = new_time_type
	stopwatch.connect("timeout", _on_stopwatch_timeout)
	stopwatch.start()

func _on_go_to_main_menu_pressed() -> void:
	GameManager.load_main_menu()

func _on_stopwatch_timeout():
	if self.time_type == TimeType.TIME_LIMIT:
		time -= 1
		if time <= 0:
			stopwatch.stop()
		else:
			update_timer_label(time)
	else:
		time += 1
		update_timer_label(time)

func update_timer_label(new_time: int):
	$TimeLabel.text = str(new_time)

func _on_end_game_pressed() -> void:
	GameManager.load_end_game()
