extends CharacterBody2D

@export var gravity: float = 1700.0
@export var flap_velocity: float = -650.0

func _physics_process(delta: float) -> void:
	# Add the gravity.
	velocity.y += gravity * delta

	# Handle jump.
	if Input.is_action_just_pressed("flap"):
		velocity.y = flap_velocity

	move_and_slide()
