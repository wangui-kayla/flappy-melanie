extends CharacterBody2D

@export var flap_velocity: float = -550.0

func _physics_process(delta: float) -> void:
	# Add the gravity.
	velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("flap"):
		velocity.y = flap_velocity

	move_and_slide()
