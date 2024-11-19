extends CharacterBody2D

@export var speed = 10
@export var bullet_prefab: PackedScene = preload("res://Prefabs/Bullet.tscn")
@export var device_id: int = 0
@export var player_id: int = 0
var dash_distance = 200
var base_speed = 10

signal shoot(bullet: PackedScene, direction: Vector2, location: Vector2, shooter_id: int)

const RECOIL_TIME = 0.2
var is_recoilling = false

func _ready() -> void:
	$RecoilTimer.wait_time = RECOIL_TIME


func _process(delta: float) -> void:
	if Input.is_action_just_pressed("first_shoot_%d"%self.device_id):
		first_shoot()

func first_shoot():
	if bullet_prefab == null:
		print("No bullet prefab assigned ;-;")
		return
	if is_recoilling == true:
		return
	shoot.emit(bullet_prefab, rotation, position, player_id)
	is_recoilling = true
	$RecoilTimer.start();

func _physics_process(delta):
	var acceleration = Vector2.ZERO

	acceleration = Input.get_vector("move_left_%d"%self.device_id, "move_right_%d"%self.device_id, "move_up_%d"%self.device_id, "move_down_%d"%self.device_id)

	acceleration = acceleration.normalized() * speed
	velocity += acceleration
	rotation = velocity.angle() + PI / 2
	velocity -= delta * velocity / 2

	move_and_slide()

func death():
	print("player %d died"%self.device_id)
	self.queue_free()

func set_device_id(new_device_id: int) -> void:
	self.device_id = new_device_id
	return

func set_player_id(new_player_id: int) -> void:
	self.player_id = new_player_id
	
	var pngs = [
		load("res://Assets/Sprites/ships/blue.png"),
		load("res://Assets/Sprites/ships/brown.png"),
		load("res://Assets/Sprites/ships/gray.png"),
		load("res://Assets/Sprites/ships/purple.png"),
	]
	var sprite = Sprite2D.new()
	sprite.texture = pngs[player_id % pngs.size()]
	sprite.scale = Vector2(1.5, 1.5)
	add_child(sprite)
	return

func _on_area_entered(area: Area2D) -> void:
	print("je rentre")
	if area.is_in_group("dash"):
		apply_dash()
		area.queue_free()
	elif area.is_in_group("speedboost"):
		apply_speedboost()
		area.queue_free()

func apply_speedboost():
	speed *= 1.5
	print("Speedboost appliqué, nouvelle vitesse :", speed)
	await get_tree().create_timer(5).timeout
	speed = base_speed
	print("Speedboost terminé, vitesse réinitialisée :", speed)
	
func apply_dash():
	var dash_distance = 150 
	if velocity.length() > 0:
		position += velocity.normalized() * dash_distance
		print("Dash effectué dans la direction :", velocity.normalized())
	else:
		print("Aucune direction valide pour le dash (joueur immobile)")

func _on_recoil_timer_timeout() -> void:
	is_recoilling = false


func _on_area_2d_area_entered(area: Area2D) -> void:
	print("je rentre")
	if area.is_in_group("dash"):
		apply_dash()
		area.get_parent().queue_free()
	elif area.is_in_group("speedboost"):
		apply_speedboost()
		area.get_parent().queue_free()
