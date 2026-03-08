extends AnimatedSprite2D


func _ready():
	var screen_size = get_viewport_rect().size
	var frame_size = sprite_frames.get_frame_texture("default", 0).get_size()
	
	var scale_x = screen_size.x / frame_size.x
	var scale_y = screen_size.y / frame_size.y
	var final_scale = max(scale_x, scale_y)
	
	scale = Vector2(final_scale, final_scale)
	
	play("default")
