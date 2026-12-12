extends StaticBody2D

var health = 100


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
	var min = 15
	var max = 40
	var sidea = randf_range(min,max)
	var sideb = randf_range(min,max)
	var sidec = randf_range(min,max)
	$body.polygon = PackedVector2Array([
	Vector2(0, -randf_range(min,max)-3),
	Vector2(sidea, -sidea),
	Vector2(sidec+3, 0),
	Vector2(sideb, sideb),
	Vector2(0, randf_range(min,max)+3),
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
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$ProgressBar.value = health
	if health <= 0:
		queue_free()
	pass
