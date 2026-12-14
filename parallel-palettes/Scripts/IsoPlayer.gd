extends CharacterBody2D
## Interior / isometric controller: free 8-directional movement, no gravity.
## Used inside buildings. (This is essentially your original top-down player.)

@export var speed: float = 300.0

func _physics_process(_delta: float) -> void:
	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction * speed
	move_and_slide()
