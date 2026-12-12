extends RigidBody2D

@onready var animated_sprite: AnimatedSprite2D = $OfficeChair
@export var push_strength := 25
@onready var target_character: CharacterBody2D = $player
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
@warning_ignore("unused_parameter")
func _physics_process(delta: float) -> void:
	
	for body in get_colliding_bodies():
		if body == target_character:
			var push_direction := (global_position-body.global_position).normalized()
			apply_central_force(push_strength*push_direction)
			
			if get_colliding_bodies() == [target_character]:
				apply_central_force(push_strength*-push_direction)
	
	

	pass


@warning_ignore("unused_parameter")
func _on_body_exited(body: CharacterBody2D) -> void:
	animated_sprite.stop()


@warning_ignore("unused_parameter")
func _on_body_entered(body: CharacterBody2D) -> void:
	animated_sprite.play()
