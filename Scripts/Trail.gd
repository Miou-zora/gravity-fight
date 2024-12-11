class_name Trail
extends Line2D

const MAX_LENGTH: int = 2000
@onready var curve := Curve2D.new()

func _ready():
	points.clear()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	curve.add_point(get_parent().position)
	
	if curve.get_baked_points().size() > MAX_LENGTH:
		curve.remove_point(0)
	
	points = curve.get_baked_points()

static func create() -> Trail:
	var scn = preload("res://Prefabs/Trail.tscn")
	return scn.instantiate()
