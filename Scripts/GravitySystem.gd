extends RigidBody2D

const GRAVITY = 9.8 * 10
var objectsList = []

@export var isStatic = false

func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	if not isStatic:
		applyGravity(delta)

func applyGravity(delta: float) -> void:
	objectsList = get_tree().get_nodes_in_group("GravitySystem")
	for object in objectsList:
		if object != self:
			var distance = object.global_position.distance_to(self.global_position)
			
			# Calculate gravitational force
			var force = (GRAVITY * object.mass) / (distance ** 2)
			var direction = (object.global_position - self.global_position).normalized()
			
			# Apply force based on mass
			var acceleration = direction * (force / mass) * delta * 1000

			# Apply acceleration
			self.apply_central_force(acceleration)

			print("{name} -> {object_name} with force {force} and acceleration {acceleration} in direction {direction}".format({"name": self.name, "object_name": object.name, "force": force, "acceleration": acceleration, "direction": direction}))
