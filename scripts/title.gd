extends Node2D

func _input(event):
	# Any key press (keyboard or gamepad button)
	if event is InputEventKey and event.pressed:
		get_tree().change_scene_to_file("res://node_2d.tscn")  # your main level scene

	# Optional: also allow mouse click / tap
	if event is InputEventMouseButton and event.pressed:
		get_tree().change_scene_to_file("res://node_2d.tscn")
