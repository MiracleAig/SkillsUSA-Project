extends Node2D

func _ready():
	# Optional: play animation, sound, or show final text
	# $AnimatedSprite2D.play("ending")  # if you have animation
	# $AudioStreamPlayer.play()  # if victory sound

	# Wait forever — no auto-switch
	pass

# Only restart or quit on specific input (e.g., Space or Esc)
func _input(event):
	if event is InputEventKey and event.pressed:
		if event.keycode == KEY_SPACE or event.keycode == KEY_ENTER:
			get_tree().change_scene_to_file("res://node_2d.tscn")  # restart main level
		elif event.keycode == KEY_ESCAPE:
			get_tree().quit()  # exit game
