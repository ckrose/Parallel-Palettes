extends Area2D
## Walk into this to travel to another world scene. Set the target in the
## Inspector on each door instance.

## The scene to load when the player enters.
@export_file("*.tscn") var target_scene: String
## Name of the Marker2D in that scene to appear at.
@export var target_spawn: String = ""

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and not target_scene.is_empty():
		Game.change_scene(target_scene, target_spawn)
