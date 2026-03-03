extends Area2D

func _on_body_entered(_body):
	if _body.name == "Myriad":
		# Safe way to reload after physics step
		call_deferred("reload_scene")

func reload_scene():
	get_tree().reload_current_scene()
