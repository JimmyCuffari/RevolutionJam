extends Line2D

@export var max_line_length: float = 1500.0
@export var point_lifespan: float = 1.2
@export var min_point_distance: float = 4.0

var can_draw = true

var trail: Array[Dictionary] = []

func _physics_process(_delta: float) -> void:
	var now: float = Time.get_ticks_msec() / 1000.0
	
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and can_draw:
		var mouse_pos: Vector2 = get_global_mouse_position()
		$"../start".show()
		if trail.is_empty() or trail.back()["pos"].distance_to(mouse_pos) >= min_point_distance:
			trail.append({ "pos": mouse_pos, "time": now })
			_check_for_loop()
		$"../start".global_position = trail[0]["pos"]
	elif !Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		can_draw = true
		trail.clear()
		$"../start".hide()
	else:
		trail.clear()
		$"../start".hide()

	_prune_trail(now)
	_update_line_visuals()

func _prune_trail(now: float) -> void:
	#while not trail.is_empty() and (now - trail.front()["time"]) > point_lifespan:
	#	trail.pop_front()
	
	while trail.size() > 2 and _get_total_length() > max_line_length:
		trail.pop_front()

func _get_total_length() -> float:
	var total: float = 0.0
	for i in range(trail.size() - 1):
		total += trail[i]["pos"].distance_to(trail[i + 1]["pos"])
	return total

func _check_for_loop() -> void:
	if trail.size() < 4:
		return
		
	var seg_b_start: Vector2 = trail[trail.size() - 2]["pos"]
	var seg_b_end: Vector2 = trail[trail.size() - 1]["pos"]
	
	for i in range(trail.size() - 4):
		var seg_a_start: Vector2 = trail[i]["pos"]
		var seg_a_end: Vector2 = trail[i + 1]["pos"]
		
		var intersection = Geometry2D.segment_intersects_segment(
			seg_a_start, seg_a_end, seg_b_start, seg_b_end
		)
		
		
		
		if intersection != null:
			_on_loop_closed(i, intersection)
			break

func _on_loop_closed(intersect_index: int, intersect_point: Vector2) -> void:
	var polygon: PackedVector2Array = [intersect_point]
	for i in range(intersect_index + 1, trail.size() - 1):
		polygon.append(trail[i]["pos"])
	
	var circle = trail.slice(intersect_index + 1)
	trail = trail.slice(0, intersect_index + 1)
	
	#for l in circle:
		
	
	for target in get_tree().get_nodes_in_group("entity"):
		if Geometry2D.is_point_in_polygon(target.global_position, polygon):
			target.health -= 10
			print("Loop completed around: ", target.name)

func _update_line_visuals() -> void:
	clear_points()
	var raycasts_node = $"../raycasts"
	for child in raycasts_node.get_children():
		raycasts_node.remove_child(child)
		child.queue_free()
	for i in trail.size():
		if i != 0:
			var ray = RayCast2D.new()
			$"../raycasts".add_child(ray)
			ray.global_position = trail[i-1]["pos"]
			ray.target_position = trail[i]["pos"] - trail[i-1]["pos"]
			ray.collide_with_bodies = true
			ray.force_raycast_update()
			
			if ray.is_colliding():
				print(ray.get_collider())
				if ray.get_collider().is_in_group("entity"):
					can_draw = false
					clear_points()
					break
	for entry in trail:
		add_point(to_local(entry["pos"]))
