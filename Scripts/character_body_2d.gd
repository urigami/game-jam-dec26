extends CharacterBody2D

var speed = 250  # speed in pixels/sec

@warning_ignore("unused_parameter")
func _physics_process(delta):
	var direction = Input.get_vector("left", "right", "up", "down")
	velocity = direction * speed

	move_and_slide()
