extends CharacterBody2D

@export var speed = 200
signal out_of_bounds

func _ready(): 
	position = get_viewport_rect().size / 2
	var direction_x = 1.0 if randf() > 0.5 else -1.0
	var direction_y = 1.0 if randf() > 0.5 else -1.0
	velocity = Vector2(direction_x,direction_y).normalized()*speed

func _physics_process(_delta):
	if position.x < 0 or position.x > get_viewport_rect().size.x:
		out_of_bounds.emit()

	var collision = move_and_collide(velocity * _delta)
	if collision:
		velocity = velocity.bounce(collision.get_normal())
		var thing_we_hit = collision.get_collider()
		if thing_we_hit.is_in_group("paddles"):
			velocity *= 1.2
