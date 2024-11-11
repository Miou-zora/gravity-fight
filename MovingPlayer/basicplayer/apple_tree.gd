extends Node2D

var player_in_area = false

func _ready() -> void:
	add_to_group("trees")

func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("Player"):
		$CollisionShape2D.disabled = true
		call_deferred("queue_free")
		print("---get arbre--")
		get_tree().get_nodes_in_group("trees")
		#$AnimatedSprite2D.stop()  # Arrête l'animation
		#$growth_timer.stop()  # Arrête le timer
		#queue_free()  # Supprime l'arbre
		

func _on_pickable_area_area_entered(area: Area2D) -> void:
	if area.is_in_group("Player"):
		player_in_area = true
		call_deferred("queue_free")
		get_node("AnimatedSprite2D").free()

func _on_pickable_area_area_exited(area: Area2D) -> void:
	if area.is_in_group("Player"):
		player_in_area = false
