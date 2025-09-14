extends Node2D

@export var block_scene : PackedScene
@onready var block_container: Node2D = $BlockContainer
@onready var score_label: Label = $Control/Score
@onready var health_1: Sprite2D = $Control/Health1
@onready var health_2: Sprite2D = $Control/Health2
@onready var health_3: Sprite2D = $Control/Health3
@onready var game_over_text: Label = $GameOver/GameOver_text
@onready var retry_button: Button = $GameOver/RetryButton



var lives := 4
var score : int
var block

func _ready():
	game_start()


func _process(delta: float) -> void:
	score_label.text = str(score)
	match lives:
		2:
			health_3.visible = false
		1:
			health_2.visible = false
		0:
			health_1.visible = false

# this is used to display UI elements with the lives remaining
func _on_ball_ball_lives() -> void:
	lives -= 1
	if lives == 0:
		get_tree().paused = true
		game_over_text.visible = true
		retry_button.visible = true

func _on_block_destroyed():
	print("BLOCK DESTROYED")
	score += 1
	if block_container.get_child_count() == 0:
		print("YOU WIN!")

func game_start():
	var cols = 10
	var rows = 8
	var block_size = Vector2(72, 24)
	var start_x = 250
	var start_y = 75
	get_tree().paused = false
	lives = 3
	score = 0
	score_label.text = str(score)
	print("Numebr of lives: " + str(lives))
	health_1.visible = true
	health_2.visible = true
	health_3.visible = true
	
	for row in range(rows):
		for col in range(cols):
			block = block_scene.instantiate()
			block.position = Vector2(start_x + col * block_size.x, start_y + row * block_size.y)
			block_container.add_child(block)
			block.connect("block_destoyed", Callable(self, "_on_block_destroyed"))
	
	game_over_text.visible = false
	retry_button.visible = false


func _on_retry_button_pressed() -> void:
	game_start()
