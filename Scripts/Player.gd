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
	if is_freeze == false && Input.is_action_just_pressed("first_shoot_%d"%self.device_id):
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
		print("Shield active: damage ignored!")
		return
	if is_crit():
		print("Critique !")
		print(amount)
		amount *= crit_damage
		print(amount)
		print("Coup critique inflige %d dégâts !" % amount)
	else:
		print("Inflige %d dégâts." % amount)
	health -= amount
	print("Player %d a pris %d dégâts. PV restants : %d" % [player_id, amount, health])

	if health <= 0:
		kill_player.emit(device_id, player_id)
		death()

func death():
	print("player %d died"%self.device_id)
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
	print("crit rate 1: ", crit_rate)
	crit_rate += 20
	print("crit rate 2: ", crit_rate)
	await get_tree().create_timer(5).timeout
	crit_rate = base_crit_rate
	print("crit rate 3: ", crit_rate)

func crit_damageboost():
	print("crit damage 1: ", crit_damage)
	crit_damage += 1
	print("crit damage 2: ", crit_damage)
	await get_tree().create_timer(5).timeout
	crit_damage = base_crit_damage
	print("crit damage 3: ", crit_damage)
	
func apply_dash():
	var dash_distance = 150 
	if velocity.length() > 0:
		position += velocity.normalized() * dash_distance
		print("Dash effectué dans la direction :", velocity.normalized())
	else:
		print("Aucune direction valide pour le dash (joueur immobile)")
		
func apply_shield():
	is_shielded = true
	
	var shield_sprite = $ShieldSprite
	if shield_sprite:
		shield_sprite.visible = true
	else:
		print("Erreur : ShieldSprite introuvable !")
	
	print("Shield activé : le joueur est temporairement invincible.")
	await get_tree().create_timer(15).timeout
	is_shielded = false
	print("Shield désactivé : le joueur peut maintenant prendre des dégâts.")
	if shield_sprite:
		shield_sprite.visible = false
		
func heal():
	health += 10

func _on_recoil_timer_timeout() -> void:
	is_recoilling = false

func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("dash"):
		apply_dash()
		area.get_parent().queue_free()
	elif area.is_in_group("speedboost"):
		apply_speedboost()
		area.get_parent().queue_free()
	elif area.is_in_group("shield"):
		apply_shield()
		area.get_parent().queue_free()
	elif area.is_in_group("heal"):
		heal()
		area.get_parent().queue_free()
	elif area.is_in_group("crit_rate"):
		crit_rateboost()
		area.get_parent().queue_free()
	elif area.is_in_group("crit_damage"):
		crit_damageboost()
		area.get_parent().queue_free()
