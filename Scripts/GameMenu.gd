extends CanvasLayer

enum TimeType { TIME_LIMIT, TIME_ELAPSED }

@onready var stopwatch := $StopwatchStageTimer
var time: int = 0
var time_type := TimeType.TIME_ELAPSED

func _on_start_stage(start_time: int, time_type: TimeType) -> void:
	time = start_time
	self.time_type = time_type
	stopwatch.connect("timeout", _on_stopwatch_timeout)
	stopwatch.start()

func _on_go_to_main_menu_pressed() -> void:
	GameManager.load_main_menu()

func _on_stopwatch_timeout():
	print("tick")
	if self.time_type == TimeType.TIME_LIMIT:
		print("time limit")
		time -= 1
		if time <= 0:
			stopwatch.stop()
		else:
			update_timer_label(time)
	else:
		print("time elapsed")
		time += 1
		update_timer_label(time)

func update_timer_label(time: int):
	$TimeLabel.text = str(time)
