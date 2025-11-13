extends RigidBody2D

## 1=вишня, 2=слива, 3=апельсин, 4=арбуз и т.д. (увеличивай для слияния)
@export var fruit_type: int = 1
## Тип после слияния (fruit_type * 2, но упрощённо)
@export var next_type: int = 2
@export var explosion_scene: PackedScene
var merged: bool = false # Флаг, чтобы не сливаться повторно

func _ready():
	#fruit_type = randi() % 4 + 1
	update_sprite()

func update_sprite():
	match fruit_type:
		1: modulate = Color.RED      # Вишня
		2: modulate = Color.PURPLE   # Слива
		3: modulate = Color.ORANGE   # Апельсин
		4: modulate = Color.GREEN    # Арбуз
		# $Sprite2D.texture = load("res://fruits/fruit" + str(fruit_type) + ".png")

func _on_body_entered(body):
	if body.name != name:
		if merged or body.merged: return
		if fruit_type == 4 and body.fruit_type == 4:
			queue_free()
			boom()
		elif body.fruit_type == fruit_type:
			merge(body)

func merge(other_fruit):
	merged = true
	other_fruit.merged = true
	
	var new_fruit = preload("res://Misc/FallinItems/fallin_item_template.tscn").instantiate()
	new_fruit.fruit_type = next_type
	new_fruit.global_position = global_position
	get_parent().add_child(new_fruit)
	
	queue_free()
	other_fruit.queue_free()
	
	get_tree().call_group("game_manager", "on_merge", next_type)

func boom():
	if explosion_scene:
		var explosion = explosion_scene.instantiate()
		explosion.global_position = global_position
		get_parent().add_child(explosion)
		explosion.play()
