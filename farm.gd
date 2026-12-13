extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var i = 0
	for entity in GameManager.collection:
		self.add_child(entity)
		i += 1
		entity.global_position = Vector2(50,50*i)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
