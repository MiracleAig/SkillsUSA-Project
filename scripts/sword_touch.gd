extends Area2D

func _on_body_entered(body):
	if body.name == "Myriad":
		get_tree().change_scene_to_file("res://ending_screen.tscn")
