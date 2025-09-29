extends CharacterBody2D

@export var speed: float = 100.0

var input_vector := Vector2.ZERO

func _physics_process(delta):
	handle_input()
	move_and_slide()
	update_sprite_direction()

func handle_input():
	input_vector = Vector2.ZERO

	if Input.is_action_pressed("move_up"):
		input_vector.y -= 1
	if Input.is_action_pressed("move_down"):
		input_vector.y += 1
	if Input.is_action_pressed("move_left"):
		input_vector.x -= 1
	if Input.is_action_pressed("move_right"):
		input_vector.x += 1
	input_vector = input_vector.normalized()
	velocity = input_vector * speed

func update_sprite_direction():
	# Optional: flip or change animation based on input_vector
	pass
