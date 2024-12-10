extends RigidBody2D

var ShooterName: String
var shooter_id: int

@onready var explosionPrefab = preload("res://Prefabs/ExplodeParticle.tscn")
var trail: Trail

signal kill_player(shooter_id: int, killed_id: int)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	contact_monitor = true
	max_contacts_reported = 1
	make_trail()

func _explode(body: Node):
	var cam = get_viewport().get_camera_2d()
	cam.apply_shake()
  
	var explosion = explosionPrefab.instantiate() as GPUParticles2D
	explosion.rotation = body.global_position.angle_to_point(self.global_position)
	get_parent().add_child(explosion)
	explosion.position = self.position
	explosion.restart()
	

	queue_free()

func _on_body_entered(body: Node) -> void:
	var groups = body.get_groups()

	if body.name != ShooterName:
		if "Player" in groups :
			if body.is_shielded:
				print("Player protégé par un bouclier, aucune action.")
			else:
				body.take_damage(10)
				if body.health <= 0:
					kill_player.emit(shooter_id, body.player_id)
		_explode(body)
				

func _on_destroy_timer_timeout() -> void:
	queue_free()

func make_trail() -> void:
	trail = Trail.create()
	add_child(trail)
	
