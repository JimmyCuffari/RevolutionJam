extends Node2D

var main_scene = preload("res://main_scene.tscn")
var farm_scene = preload("res://farm.tscn")

enum locations {
	MAIN,
	FARM
}

var collection = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	print(collection)
	pass

func get_location(loc):
	match loc:
		locations.MAIN:
			return main_scene
		locations.FARM:
			return farm_scene
