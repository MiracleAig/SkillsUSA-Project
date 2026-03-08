extends CharacterBody2D

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D  # change $AnimatedSprite2D to your node's name if different

@export var gravity: float = 600.0
@export var fly_force: float = -1200.0   
@export var walk_speed: float = 200.0    

@export var spawn_marker: Marker2D
var spawn_position: Vector2

var bus_idx = -1
var resetting := false

func _ready():
	spawn_position = spawn_marker.global_position
	bus_idx = AudioServer.get_bus_index("MicRecord")
	
	if bus_idx != -1:
		AudioServer.set_bus_send(bus_idx, "")

func _physics_process(delta):
	
	if bus_idx == -1:
		return
	# Mic volume
	var peak_db = AudioServer.get_bus_peak_volume_left_db(bus_idx, 0)
	var vol = db_to_linear(peak_db)
	vol = clamp(vol * 15.0, 0.0, 1.0)  # your amplification
	var is_loud_enough = vol > 0.67     # your threshold

	# Horizontal input (left/right)
	var direction = Input.get_axis("left", "right")  
	velocity.x = direction * walk_speed
	if direction > 0:
		animated_sprite.flip_h = false  # face right
	elif direction < 0:
		animated_sprite.flip_h = true   # face left
	# Vertical physics
	velocity.y += gravity * delta

	if is_loud_enough:
		velocity.y += fly_force * delta

	# Apply movement + collision
	move_and_slide()
	
	
	# Reset the player if it touches a thorn
	
	if resetting:
		return
	
	for i in range(get_slide_collision_count()):
		var col := get_slide_collision(i)
		var collider := col.get_collider()
		
		if collider is TileMapLayer and collider.name == "Obstacles":
			resetting = true
			call_deferred("reset_to_spawn")
			return
	
	# Animation logic
	if direction != 0:  # moving left or right
		animated_sprite.play("walk")
		animated_sprite.speed_scale = abs(velocity.x) / walk_speed  # speed up animation with walk speed
		animated_sprite.flip_h = direction < 0  # flip left when moving left
	else:
		animated_sprite.play("idle")
		animated_sprite.speed_scale = 1.0  # normal idle speed

# Jump animation
	if not is_on_floor():
		animated_sprite.play("jump")
		# Optional: frame based on velocity
		var jump_progress = clamp((velocity.y + 1000) / 2000, 0.0, 1.0)  # 0 = start jump, 1 = peak/fall
		animated_sprite.frame = int(jump_progress * (animated_sprite.sprite_frames.get_frame_count("jump") - 1))

func reset_to_spawn():
	set_deferred("global_position", spawn_position)
	velocity = Vector2.ZERO
	resetting = false
