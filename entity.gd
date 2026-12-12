extends StaticBody2D

var health = 100

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var fill_style = StyleBoxFlat.new()
	fill_style.bg_color = Color(1.0, 1.0, 0.0, 1.0) # Yellow
	$ProgressBar.add_theme_stylebox_override("fill", fill_style)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$ProgressBar.value = health
	if health <= 0:
		queue_free()
	pass
