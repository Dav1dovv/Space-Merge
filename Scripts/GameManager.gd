extends Node2D

@onready var score_label : Label = $CanvasLayer/Label
@onready var preview_sprite: TextureRect = $CanvasLayer/TextureRect
@onready var preview_label: Label = $CanvasLayer/TextureRect/Label

var score: int = 0
var fruit_scene = preload("res://Misc/FallinItems/fallin_item_template.tscn")

var next_fruit_type: int = 1 

func _ready():
	add_to_group("game_manager")
	score_label.text = "Score: 0"
	generate_next_fruit()

func generate_next_fruit():
	next_fruit_type = randi() % 4 + 1
	update_preview()

func update_preview():  
	match next_fruit_type:
		1: preview_sprite.modulate = Color.RED      # Вишня
		2: preview_sprite.modulate = Color.PURPLE   # Слива  
		3: preview_sprite.modulate = Color.ORANGE   # Апельсин
		4: preview_sprite.modulate = Color.GREEN    # Арбуз
	preview_label.text = str(next_fruit_type)

func _input(event):
	if Input.is_action_just_released("drop_fruit"):
		drop_fruit(next_fruit_type)

func drop_fruit(frt_indx : int):
	# Используем заранее сгенерированный тип!
	var fruit = fruit_scene.instantiate()
	fruit.global_position = Vector2(get_local_mouse_position().x, -50)
	fruit.fruit_type = next_fruit_type  # <-- БЕЗ РАНДОМА!
	fruit.next_type = next_fruit_type * 2 if next_fruit_type < 4 else 4
	add_child(fruit)
	
	# Генерируем новый превью для следующего
	generate_next_fruit()

func on_merge(new_type: int):
	score += new_type * 10
	score_label.text = "Score: " + str(score)
