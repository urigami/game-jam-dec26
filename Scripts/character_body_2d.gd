extends CharacterBody2D
@onready var animated_sprite: AnimatedSprite2D = $Player_Animation_Sprite

var speed = 250  

@warning_ignore("unused_parameter")
func _physics_process(delta):
	var direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = direction * speed

	move_and_slide()
	if Input.is_action_pressed("ui_down"):
		animated_sprite.play("towards")

	if Input.is_action_pressed("ui_up"):
		animated_sprite.play("away")

	if Input.is_action_pressed("ui_left"):
		animated_sprite.play("left")

	if Input.is_action_pressed("ui_right"):
		animated_sprite.play("right")
		
	if direction == Vector2.ZERO:
		animated_sprite.stop()
