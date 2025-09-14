extends StaticBody2D

signal block_destoyed

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

var color_array = ["red", "blue", "green", "yellow", "black"] 
var hp : int
var death := false
var color : String

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	death = false
	pick_color()
	sprite_change()
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if hp <= 0:
		death = true
		queue_free()
		block_destoyed.emit()
	
	sprite_change()

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("Ball"):
		hp -= 1


# we will pick the color here, defining the color will also define the max HP
func pick_color():
	color = color_array[randi() % color_array.size()]
	#print("Color picked was  " + color)
	match color:
		"black":
			hp = 5
			animated_sprite_2d.play("black")
		"red":
			hp = 4
			animated_sprite_2d.play("red")
		"blue":
			hp = 3
			animated_sprite_2d.play("blue")
		"green":
			hp = 2
			animated_sprite_2d.play("green")
		"yellow":
			hp = 1
			animated_sprite_2d.play("yellow")

# we need the sprite to change based on the HP
func sprite_change():
	animated_sprite_2d.frame = hp - 1
