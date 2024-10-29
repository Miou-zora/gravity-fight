extends RigidBody2D

const SHARD_PREFAB = preload("res://Prefabs/Shard.tscn")


func _ready():
	contact_monitor = true
	max_contacts_reported = 1

func _process(delta: float) -> void:
	var i = 1
	i += 1

func _on_body_entered(body: Node) -> void:
	var triangles = generate_triangles()
	var new_parent = get_parent().get_parent()
	var texture = get_entity_texture()
	for triangle in triangles:
		var center = Vector2((triangle[0].x + triangle[1].x + triangle[2].x)/3.0,(triangle[0].y + triangle[1].y + triangle[2].y)/3.0)
		var shard = SHARD_PREFAB.instantiate()
		
		new_parent.add_child(shard)
		
		var shrunk_triangles = Geometry2D.offset_polygon(triangle, -3.0)
		if shrunk_triangles.size() > 0:
			shard.get_node("CollisionPolygon2D").set_deferred("polygon", shrunk_triangles[0])
			shard.get_node("Polygon2D").polygon = shrunk_triangles[0]
		else:
			shard.get_node("CollisionPolygon2D").polygon = triangle
			shard.get_node("Polygon2D").polygon = triangle
		
		shard.get_node("Polygon2D").texture = texture
	self.get_parent().queue_free()

func get_entity_texture() -> ImageTexture:
	var image = Image.create_empty(100, 100, false, Image.FORMAT_RGBAF)
	image.fill(Color.BLUE)
	var texture = ImageTexture.new()
	texture.set_image(image)
	return texture

func generate_triangles() -> Array:
	var coll_poly = self.get_node("CollisionPolygon2D")
	var splited_polygons = add_random_point_inside_poly(coll_poly, 3)
	var delaunay = Geometry2D.triangulate_delaunay(splited_polygons)
	var triangles = []
	for i in range(0, delaunay.size(), 3):
		triangles.append([splited_polygons[delaunay[i + 2]], splited_polygons[delaunay[i + 1]], splited_polygons[delaunay[i]]])
	return triangles

func add_random_point_inside_poly(coll_poly: CollisionPolygon2D, number_of_new_points: int) -> PackedVector2Array:
	var _rect = Rect2()
	_rect.position = coll_poly.polygon[0]
	for point in coll_poly.polygon:
		_rect = _rect.expand(point)

	var new_polygons = []
	var point: Vector2
	for i in range(number_of_new_points):
		while true:
			point = _rect.position + Vector2(randi_range(0, _rect.size.x), randi_range(0, _rect.size.y))
			if Geometry2D.is_point_in_polygon(point, coll_poly.polygon):
				break

		new_polygons.append(point)
	new_polygons.append_array(coll_poly.polygon)
	return new_polygons
