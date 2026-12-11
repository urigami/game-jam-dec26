extends RigidBody2D

@export var push_strength := 0.1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	
	for body in get_colliding_bodies():
		if body is CharacterBody2D:
			var push_direction := (global_position-body.global_position).normalized()
			apply_central_force(push_strength*push_direction)
			
			if get_colliding_bodies() == []:
				apply_central_force(push_strength*-push_direction)
	
		
	
	pass
