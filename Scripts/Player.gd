extends CharacterBody2D

@export var speed = 10

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	pass

func _physics_process(delta):
	var acceleration = Vector2.ZERO

	acceleration = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	acceleration = acceleration.normalized() * speed
	velocity += acceleration
	rotation = velocity.angle() + PI / 2
	velocity -= delta * velocity / 2

	move_and_slide()
