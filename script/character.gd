extends CharacterBody2D

@export var speed = 400
@export var move_up : String
@export var move_down : String

func _physics_process(_delta):
	get_input()
	move_and_slide()

func get_input():
	var input_direction = Input.get_axis(move_up, move_down)
	velocity = transform.y * input_direction * speed
