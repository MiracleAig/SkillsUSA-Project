extends Control

var scene_name
var scene_loaded

func _ready():
	get_window().grab_focus()
	if !scene_loaded:
		scene_name = get_current_scene_name()

func _input(event):
	if scene_name == "Start Screen":
		if event is InputEventKey and event.pressed:
			get_tree().change_scene_to_file("res://scenes/main.tscn") 
			scene_loaded = true
	else:
		print("not on scene")

	if scene_name == "Start Screen":
		if event is InputEventMouseButton and event.pressed:
			get_tree().change_scene_to_file("res://scenes/main.tscn")
			scene_loaded = true
			
func get_current_scene_name():
	return get_tree().current_scene.name
