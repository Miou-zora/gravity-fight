extends Camera2D

var zoom_factor: float = 600.0
var max_zoom: float = 2.0
var min_zoom: float = 0.1

@export var randomStrength: float = 3.0
@export var shakeFade: float = 5.0

var rng = RandomNumberGenerator.new()
var shake_strength: float = 0.0

func _ready() -> void:
	pass

	
func randomOffset() -> Vector2:
	return Vector2(rng.randf_range(-shake_strength, shake_strength), rng.randf_range(-shake_strength, shake_strength))

func apply_shake():
	shake_strength = randomStrength

func _process(delta: float) -> void:
	var players = get_tree().get_nodes_in_group("Player")

	if len(players) == 0:
		position = Vector2(576, 324)
		return
	
	moving(players)
	if shake_strength > 0:
		shake_strength = lerpf(shake_strength, 0, shakeFade * delta)
		offset = randomOffset()

	zooming(players)

func zooming(players: Array) -> void:
	var longest_dist: float = 100

	for player in players:
		for other_player in players:
			if player == other_player:
				continue
			var dist =	player.position.distance_to(other_player.position)
			longest_dist = max(longest_dist, dist)
	var z = zoom_factor / longest_dist
	z = clamp(z, min_zoom, max_zoom)
	self.zoom = Vector2(z, z)

func moving(players: Array) -> void:
	var average_pos = Vector2.ZERO

	for player in players:
		average_pos += player.position
	average_pos /= len(players)
	position = position.lerp(average_pos, 0.1)
