extends StaticBody2D

var health = 100

enum States{
	IDLE,
	#WALKING,
	ATTACKING,
	#SHOOTING
}
var doing_action = false
var action = States.IDLE
var in_collection = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var fill_style = StyleBoxFlat.new()
	fill_style.bg_color = Color(1.0, 1.0, 0.0, 1.0) # Yellow
	$ProgressBar.add_theme_stylebox_override("fill", fill_style)
	$head.position = Vector2(0,randf_range(-15,15))
	var hmin = 10
	var hmax = 16
	var hsidea = randf_range(hmin,hmax)
	var hsideb = randf_range(hmin,hmax)
	var hsidec = randf_range(hmin,hmax)
	$head.polygon = PackedVector2Array([
	Vector2(0, -randf_range(hmin,hmax)-3),
	Vector2(hsidea, -hsidea),
	Vector2(hsidec+3, 0),
	Vector2(hsideb, hsideb),
	Vector2(0, randf_range(hmin,hmax)+3),
	Vector2(-hsideb, hsideb),
	Vector2(-hsidec-3, 0),
	Vector2(-hsidea, -hsidea),
	])
	$head.color = Color(randf(),randf(),randf())
	var bmin = 15
	var bmax = 40
	var sidea = randf_range(bmin,bmax)
	var sideb = randf_range(bmin,bmax)
	var sidec = randf_range(bmin,bmax)
	$body.polygon = PackedVector2Array([
	Vector2(0, -randf_range(bmin,bmax)-3),
	Vector2(sidea, -sidea),
	Vector2(sidec+3, 0),
	Vector2(sideb, sideb),
	Vector2(0, randf_range(bmin,bmax)+3),
	Vector2(-sideb, sideb),
	Vector2(-sidec-3, 0),
	Vector2(-sidea, -sidea),
	])
	$body.color = Color(randf(),randf(),randf())
	var eyesize = randf_range(0.05, 0.35)
	var ewidth = randf_range(1,30)
	var eheight = randf_range(-hmin,hmin)
	$head/leye.texture = $head/leye.texture.duplicate()
	$head/reye.texture = $head/reye.texture.duplicate()

	$head/reye.position = Vector2(ewidth/2,eheight)
	$head/leye.position = Vector2(-ewidth/2,eheight)
	$head/leye.texture.fill_to = Vector2(0.5,eyesize)
	$head/reye.texture.fill_to = Vector2(0.5,eyesize)
	var head_range = randf_range(-10,10)
	var head_duration = randf_range(0.5,4)
	var body_range = randf_range(-10,10)
	var body_duration = randf_range(0.5,8)
	
	var headtween = create_tween().set_loops()
	headtween.tween_property($head, "position:y", -head_range, head_duration)\
		.set_trans(Tween.TRANS_SINE)\
		.set_ease(Tween.EASE_IN_OUT)
	headtween.tween_property($head, "position:y", 0.0, head_duration)\
		.set_trans(Tween.TRANS_SINE)\
		.set_ease(Tween.EASE_IN_OUT)
	var bodytween = create_tween().set_loops()
	bodytween.tween_property($body, "position:y", -body_range, body_duration)\
		.set_trans(Tween.TRANS_SINE)\
		.set_ease(Tween.EASE_IN_OUT)
	bodytween.tween_property($body, "position:y", 0.0, body_duration)\
		.set_trans(Tween.TRANS_SINE)\
		.set_ease(Tween.EASE_IN_OUT)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$ProgressBar.value = health
	
	if health <= 0:
		var dupe = self.duplicate()
		dupe.in_collection = true
		GameManager.collection.append(dupe)
		queue_free()
		
	
	if !doing_action and !in_collection:
		action = States.values().pick_random()
		
		match(action):
			States.IDLE:
				idle()
			States.ATTACKING:
				attack()
		
		doing_action = true
	pass

func idle():
	var distance = randf_range(0,50)
	var dir := Vector2.from_angle(randf_range(0.0, TAU))
	var target_position = global_position + (dir.normalized() * distance)
	while !get_viewport_rect().has_point(get_viewport().get_canvas_transform() * target_position):
		dir = Vector2.from_angle(randf_range(0.0, TAU))
		target_position = global_position + (dir.normalized() * distance)
	var tween = create_tween()
	tween.tween_property(self, "global_position", target_position, randf_range(2,7))\
		.set_trans(Tween.TRANS_SINE)\
		.set_ease(Tween.EASE_IN_OUT)
	await tween.finished
	doing_action = false


func attack():
	var distance = randf_range(70,200)
	var dir := Vector2.from_angle(randf_range(0.0, TAU))
	var target_position = global_position + (dir.normalized() * distance)
	while !get_viewport_rect().has_point(get_viewport().get_canvas_transform() * target_position):
		dir = Vector2.from_angle(randf_range(0.0, TAU))
		target_position = global_position + (dir.normalized() * distance)
	var tween = create_tween()
	tween.tween_property(self, "global_position", target_position, 1)\
		.set_trans(Tween.TRANS_SINE)\
		.set_ease(Tween.EASE_IN_OUT)
	await tween.finished
	doing_action = false
