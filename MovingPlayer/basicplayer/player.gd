extends Area2D
signal hit

@export var speed = 400
var screen_size
var inventory = []

func _ready():
	screen_size = get_viewport_rect().size
	hide()
	
func _process(delta):
	var velocity = Vector2.ZERO
	if Input.is_action_pressed("move_right"):
		velocity.x += 1
	if Input.is_action_pressed("move_left"):
		velocity.x -= 1
	if Input.is_action_pressed("move_up"):
		velocity.y -= 1
	if Input.is_action_pressed("move_down"):
		velocity.y += 1
	
	if velocity.length() >= 0:
		velocity = velocity.normalized() * speed;
		$AnimatedSprite2D.play()
	else:
		$AnimatedSprite2D.stop(	)
		
	position += velocity * delta
	position = position.clamp(Vector2.ZERO, screen_size)
	
	if velocity.x != 0:
		$AnimatedSprite2D.animation = "walk"
		$AnimatedSprite2D.flip_h = velocity.x < 0
	elif velocity.y != 0:
		$AnimatedSprite2D.animation = "up"
	
func start(pos):
	position = pos
	show()
	$CollisionShape2D.disabled = false

func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("trees"):
		print("Suppression de :", area.name, " - Parent :", area.get_parent())
		area.set_deferred("collision_layer", 0)
		area.set_deferred("collision_mask", 0)
		add_to_inventory(area)
		area.queue_free()
		
func add_to_inventory(item: Area2D):
	# Store item name and icon path in a dictionary for each item
	var item_data = {
		"name": item.name,
		"icon": preload("res://art/inventory-slot.png")  # Replace with actual icon path
	}
	inventory.append(item_data)
	print("Inventaire actuel: ", inventory)
	#update_inventory_display()


#func _on_body_entered(body: Node2D) -> void:
	#print("enemy")
	#je garde ça pour pouvoir faire mourir mon perso si j'ai besoin
	#hide()
	#hit.emit()
	#$CollisionShape2D.set_deferred("disabled", true)
