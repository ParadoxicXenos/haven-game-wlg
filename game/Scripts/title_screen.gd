extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass#if Input.is_action_just_pressed("a"):
		#get_tree().change_scene_to_file("res://Scenes/levels_3.tscn")

func _on_start_button_pressed() -> void:
	print("DAIUSHDSADIUSAHIUDHSIUAHIUDHSAIUHDIUSHAIUDHIUSAH")
	get_tree().change_scene_to_file("res://Scenes/levels_3.tscn")
