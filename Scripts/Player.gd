extends CharacterBody2D

@export var bullet_prefab: PackedScene = preload("res://Prefabs/Bullet.tscn")
@export var shield_texture: Texture2D = preload("res://Assets/Sprites/items/shield.png")
@export var device_id: int = 0
@export var player_id: int = 0

@export var is_freeze: bool = false
@export var speed: int = 10
@export var max_health: int = 50
@export var crit_rate: int = 60
@export var crit_damage: int = 2

var stored_item: String = ""

var health: int = max_health
var dash_distance: int = 200
var base_speed: int = 10
var base_crit_rate: int = 10
var base_crit_damage: int = 2

signal shoot(bullet: PackedScene, direction: Vector2, location: Vector2, shooter_id: int)
signal kill_player(shooter_id: int, killed_id: int)

var PLAYERS_SPRITES = [
	preload("res://Assets/Sprites/ships/blue.png"),
	preload("res://Assets/Sprites/ships/brown.png"),
	preload("res://Assets/Sprites/ships/gray.png"),
	preload("res://Assets/Sprites/ships/purple.png")
]
const PLAYERS_COLORS = [[Vector3(0.0, 0.5, 0.8), Vector3(0.2, 0.8, 2.5)], [Vector3(0.0, 0.2, 0.0), Vector3(1.60, 0.8, 0.2)]]
const RECOIL_TIME = 0.2
var is_recoilling = false
var is_shielded = false

func _ready() -> void:
	$RecoilTimer.wait_time = RECOIL_TIME
	
	var shield_sprite = Sprite2D.new()
	shield_sprite.texture = shield_texture
	shield_sprite.name = "ShieldSprite"
	shield_sprite.scale = Vector2(0.6, 0.6)  # Ajustez la taille selon vos besoins
	shield_sprite.visible = false
	add_child(shield_sprite)

func _process(_delta: float) -> void:
	if is_freeze == false:
		if Input.is_action_just_pressed("first_shoot_%d"%self.device_id):
			first_shoot()
		if Input.is_action_just_pressed("use_item_%d" % device_id):
			use_stored_item()

func first_shoot():
	if bullet_prefab == null:
		return
	if is_recoilling == true:
		return
	
	shoot.emit(bullet_prefab, rotation, position, player_id)
	is_recoilling = true
	$RecoilTimer.start();

func _physics_process(delta: float):
	if not is_freeze:
		move_player(delta)
	
func move_player(delta: float):
	var acceleration = Vector2.ZERO
	
	acceleration = Input.get_vector("move_left_%d"%self.device_id, "move_right_%d"%self.device_id, "move_up_%d"%self.device_id, "move_down_%d"%self.device_id)
	acceleration = acceleration.normalized() * speed
	velocity += acceleration
	rotation = velocity.angle() + PI / 2
	velocity -= delta * velocity / 2
	move_and_slide()
	
func take_damage(amount: int) -> void:
	if is_shielded:
		return
	if is_crit():
		amount *= crit_damage
	health -= amount

	if health <= 0:
		kill_player.emit(device_id, player_id)
		death()

func death():
	emit_signal("player_died", player_id)
	self.queue_free()

func set_device_id(new_device_id: int) -> void:
	self.device_id = new_device_id
	return

func set_player_id(new_player_id: int) -> void:
	self.player_id = new_player_id

	var material := self.get_node("Flames").material as Material
	if material:
		self.get_node("Flames").material = material.duplicate()
		material = self.get_node("Flames").material
		material.set_shader_parameter("RemapValueA", PLAYERS_COLORS[(player_id) % len(PLAYERS_COLORS)][0])
		material.set_shader_parameter("RemapValueB", PLAYERS_COLORS[(player_id) % len(PLAYERS_COLORS)][1])
	else:
		print("Should not append")
	var sprite = Sprite2D.new()
	sprite.texture = PLAYERS_SPRITES[player_id % PLAYERS_SPRITES.size()]
	sprite.scale = Vector2(1.5, 1.5)
	add_child(sprite)
	return

func apply_speedboost():
	speed *= 1.5
	await get_tree().create_timer(5).timeout
	speed = base_speed

func is_crit() -> bool:
	return randf() * 100 < crit_rate
	
func crit_rateboost():
	crit_rate += 20
	await get_tree().create_timer(5).timeout
	crit_rate = base_crit_rate

func crit_damageboost():
	crit_damage += 1
	await get_tree().create_timer(5).timeout
	crit_damage = base_crit_damage
	
func apply_dash():
	var dash_distance = 150 
	if velocity.length() > 0:
		position += velocity.normalized() * dash_distance
		
func apply_shield():
	is_shielded = true
	var shield_sprite = $ShieldSprite
	if shield_sprite:
		shield_sprite.visible = true
	await get_tree().create_timer(7).timeout
	is_shielded = false
	if shield_sprite:
		shield_sprite.visible = false

func heal():
	health += 10

func _on_recoil_timer_timeout() -> void:
	is_recoilling = false

func _on_area_2d_area_entered(area: Area2D) -> void:
	if stored_item == "" and area.is_in_group("item"):
		stored_item = area.get_parent().name # Stocke le nom de l'objet
		print("Objet ramassé :", stored_item)
		area.get_parent().queue_free()

func use_stored_item() -> void:
	if stored_item == "":
		print("Aucun objet à utiliser.")
		return
	
	if stored_item.find("Dash") != -1:
		apply_dash()
	elif stored_item.find("SpeedBoost") != -1:
		apply_speedboost()
	elif stored_item.find("Shield") != -1:
		apply_shield()
	elif stored_item.find("Heal") != -1:
		heal()
	elif stored_item.find("CritRate") != -1:
		crit_rateboost()
	elif stored_item.find("CritDamage") != -1:
		crit_damageboost()
	else:
		print("Objet inconnu :", stored_item)
		return
	
	print("Objet utilisé :", stored_item)
	stored_item = ""
