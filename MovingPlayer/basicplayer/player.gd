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
		add_to_inventory(area, "tree")
		area.queue_free()
	elif area.is_in_group("item2"):
		print("Suppression de :", area.name, " - Parent :", area.get_parent())
		area.set_deferred("collision_layer", 0)
		area.set_deferred("collision_mask", 0)
		add_to_inventory(area, "item2")
		area.queue_free()
		
func add_to_inventory(item: Area2D, type: StringName):
	if type == "tree":
		var item_data = {
			"name": item.name,
			"icon": preload("res://art/enemyFlyingAlt_1.png")  # Replace with actual icon path
		}
		inventory.append(item_data)
	elif type == "item2":
		print("arbre")
		var item_data = {
			"name": item.name,
			"icon": preload("res://art/enemySwimming_1.png")  # Replace with actual icon path
		}
		inventory.append(item_data)
	print("Inventaire actuel: ", inventory)
	update_inventory_display()

func update_inventory_display():
	var inventory_ui = get_node("../inventory")
	
	if inventory.size() > inventory_ui.get_child_count():
		print("Erreur : Pas assez de slots pour afficher tous les items.")
		return
	for i in range(inventory.size()):
		var slot = inventory_ui.get_child(i)
		if slot is TextureRect:
			var item_container = Control.new()
			item_container.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			item_container.size_flags_vertical = Control.SIZE_EXPAND_FILL

			var item_icon = TextureRect.new()
			item_icon.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			item_icon.size_flags_vertical = Control.SIZE_EXPAND_FILL
			if inventory[i].has("icon") and inventory[i]["icon"] is Texture2D:
				item_icon.texture = inventory[i]["icon"]
				item_icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED 
				
				item_icon.custom_minimum_size = Vector2(32, 32)
				item_icon.position = Vector2(4, 4)
				
				item_container.add_child(item_icon)
				slot.add_child(item_container)
				
				print("Item ajouté dans l'inventaire à l'emplacement", i)
			else:
				print("Erreur : L'icône n'est pas une Texture2D pour l'item", inventory[i]["name"])
		else:
			print("Erreur : le slot n'est pas un TextureRect, c'est un", slot)
			
