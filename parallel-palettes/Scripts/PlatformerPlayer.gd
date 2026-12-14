extends CharacterBody2D
## Outdoor / platformer controller: left-right movement, gravity, and jumping.
## Used in the overworld.

@export var speed: float = 700.0
@export var jump_velocity: float = -550.0

func _physics_process(delta: float) -> void:
	# Apply gravity while airborne.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Jump only when standing on the ground.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity

	# Horizontal movement (ignores up/down — this is a side view).
	var direction := Input.get_axis("move_left", "move_right")
	velocity.x = direction * speed

	move_and_slide()
