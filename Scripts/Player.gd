extends CharacterBody2D

@export var speed = 10
@export var bullet_prefab: PackedScene = preload("res://Prefabs/Bullet.tscn")
@export var device_id: int = 0
@export var player_id: int = 0

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("first_shoot"):
		first_shoot(delta)

func first_shoot(_delta: float): # delta is not used here but it should be used for a delay
	if bullet_prefab == null:
		print("No bullet prefab assigned ;-;")
		return
	var bullet = bullet_prefab.instantiate() as RigidBody2D
	bullet.ShooterName = self.name
	bullet.transform = self.transform
	bullet.rotation = self.transform.get_rotation()
	bullet.linear_velocity = Vector2(1000, 0).rotated(self.transform.get_rotation() - PI / 2)
	bullet.position = bullet.position + Vector2(30, 0).rotated(self.transform.get_rotation() - PI / 2)
	get_parent().get_parent().add_child(bullet)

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
	return
