extends Line2D

var queue: Array
@export var MAX_LENGTH: int
@onready var curve := Curve2D.new()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	curve.add_point(get_parent().position)
	if curve.get_baked_points().size() > MAX_LENGTH:
		curve.remove_point(0)
	clear_points()
	
	points = curve.get_baked_points()
