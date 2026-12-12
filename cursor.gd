extends Node2D


var line_length = 50
var points = []
var is_drawing: bool = false
var min_distance: float = 20.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	queue_redraw()
	$Cursor.global_position = get_global_mouse_position()
	pass
