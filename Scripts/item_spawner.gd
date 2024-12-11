extends Node2D

@export var item_prefabs: Array = [
	preload("res://Prefabs/SpeedBoost.tscn"),
	preload("res://Prefabs/Shield.tscn"),
	preload("res://Prefabs/Heal.tscn"),
	preload("res://Prefabs/CritRate.tscn"),
	preload("res://Prefabs/CritDamage.tscn"),
	preload("res://Prefabs/Dash.tscn"),
]

@export var spawn_area_size: Vector2 = Vector2(700, 800)
@export var min_spawn_time: float = 3.0
@export var max_spawn_time: float = 5.0

func _ready() -> void:
	_spawn_random_item()

func _spawn_random_item() -> void:
	var item_scene = item_prefabs[randi() % item_prefabs.size()]
	var item_instance = item_scene.instantiate()
	item_instance.scale = Vector2(0.5, 0.5)

	var spawn_position = Vector2(
		randf() * spawn_area_size.x - spawn_area_size.x / 2,
		randf() * spawn_area_size.y - spawn_area_size.y / 2
	)
	item_instance.position = spawn_position
	add_child(item_instance)

	var next_spawn_time = randf_range(min_spawn_time, max_spawn_time)
	var tree = get_tree()
	if tree != null:
		var timer = get_tree().create_timer(next_spawn_time)
		timer.connect("timeout", _spawn_random_item)
