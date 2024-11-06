extends Node2D

var state = "no apples"
var player_in_area = false

var apple = preload("res://Scene/apple_collectable.tscn")

func _ready() -> void:
	if state == "no apples":
		$growth_timer.start()

func _process(delta):
	if state == "no apples":
		$AnimatedSprite2D.play("no apples")
	if state == "apples":
		$AnimatedSprite2D.play("apples")
		if player_in_area:
			if Input.is_action_just_pressed("e"):
				#print("jappuie e")
				state = "no apples"
				drop_apple()

func _on_growth_timer_timeout() -> void:
	if state == "no apples":
		state = "apples"


func _on_pickable_area_area_entered(area: Area2D) -> void:
	if area.is_in_group("Player"):
		player_in_area = true
		#print("p dans zone")


func _on_pickable_area_area_exited(area: Area2D) -> void:
	if area.is_in_group("Player"):
		player_in_area = false
		#print("p pas zone")
		
func drop_apple():
	var apple_instance = apple.instantiate()
	apple_instance.global_position = $Marker2D.global_position
	get_parent().add_child(apple_instance)
	
	await get_tree().create_timer(3).timeout
	$growth_timer.start()
	
	
	
	
	
	
	
