extends CharacterBody2D

signal ball_lives

@export var speed := 600.0
@onready var paddle: CharacterBody2D = $"../Paddle"

var playing = false
var lives := 3
var screen_size : Vector2
var angle_deg
var angle_rad


func _ready() -> void:
	screen_size = get_viewport_rect().size
	playing = false
	randomize()
	# Pick a random angle between -150° and 150° (but not straight up/down)
	angle_deg = randi_range(-60, 60)
	angle_rad = deg_to_rad(angle_deg)
	velocity = Vector2.UP.rotated(angle_rad) * speed
	lives = 3
	ball_lives.emit()

func _physics_process(delta: float) -> void:
	if not playing:
		position.x = paddle.position.x
	
	if not playing and Input.is_action_just_pressed("start"):
		playing = true
		print("playing")

	if playing:
		var collision = move_and_collide(velocity * delta)
		if collision:
			if collision.get_collider().is_in_group("Paddle"):
				_bounce_from_paddle(collision)
			else:
				# Reflect the velocity based on the collision normal
				velocity = velocity.bounce(collision.get_normal())

func _process(delta: float) -> void:
	if position.y > screen_size.y:
		lives -= 1
		ball_lives.emit()
		ball_respawn()

func _bounce_from_paddle(collision: KinematicCollision2D):
	var paddle = collision.get_collider()
	var cs = paddle.get_node("CollisionShape2D")
	var shape = cs.shape
	var paddle_width: float
	
	if shape is RectangleShape2D:
		paddle_width = shape.extents.x * 2.0
	elif shape is CapsuleShape2D:
		paddle_width = shape.radius * 2.0
	elif shape is CircleShape2D:
		paddle_width = shape.radius * 2.0
	else:
		# fallback: approximate from bounding box
		paddle_width = cs.get_transformed_aabb().size.x
	
	var offset = (global_position.x - paddle.global_position.x) / (paddle_width / 2)

	# Clamp to -1, 1 so never exceeds
	offset = clamp(offset, -1.0, 1.0)
	
	# Max angle from vertical (e.g. 60° left/right)
	var max_angle = deg_to_rad(45)
	
	# Calculate new direction
	var angle = offset * max_angle
	velocity = Vector2.UP.rotated(angle) * speed


func ball_respawn():
	velocity = Vector2.ZERO
	position.x = paddle.position.x
	position.y = paddle.position.y - 17
	playing = false
	randomize()
	angle_deg = randi_range(-60, 60)
	angle_rad = deg_to_rad(angle_deg)

	velocity = Vector2.UP.rotated(angle_rad) * speed
