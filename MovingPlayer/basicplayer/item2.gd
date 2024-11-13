extends Node2D

var player_in_area = false

func _ready() -> void:
	add_to_group("item2")

func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("Player"):
		$CollisionShape2D.disabled = true
		call_deferred("queue_free")
		print("---get arbre--")
		get_tree().get_nodes_in_group("item2")

func _on_pickable_area_area_entered(area: Area2D) -> void:
	if area.is_in_group("Player"):
		player_in_area = true
		call_deferred("queue_free")
		

func _on_pickable_area_area_exited(area: Area2D) -> void:
	if area.is_in_group("Player"):
		player_in_area = false
