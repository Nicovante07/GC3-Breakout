extends CharacterBody2D

@export var speed := 700
var screen_size
var fixed_y := 600.0

func _ready() -> void:
	screen_size = get_viewport_rect().size
	position.y = fixed_y
	print(screen_size)


func _physics_process(delta: float) -> void:
	var direction := Input.get_axis("left", "right")
	
	if direction:
		velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)

	velocity.y = 0 
	position.x = clamp(position.x, 0, screen_size.x)
	position.y = fixed_y
	
	move_and_slide()
