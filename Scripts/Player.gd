extends CharacterBody2D

@export var speed = 10
func _ready() -> void:
	pass

func _process(delta: float) -> void:
	pass

func _physics_process(delta):
	var acceleration = Vector2.ZERO

	if Input.is_action_pressed("move_right"):
		acceleration.x += 1
	if Input.is_action_pressed("move_left"):
		acceleration.x -= 1
	if Input.is_action_pressed("move_down"):
		acceleration.y += 1
	if Input.is_action_pressed("move_up"):
		acceleration.y -= 1
	
	acceleration = acceleration.normalized() * speed
	velocity += acceleration
	rotation = velocity.angle() + PI / 2
	velocity -= delta * velocity / 2

	move_and_slide()
