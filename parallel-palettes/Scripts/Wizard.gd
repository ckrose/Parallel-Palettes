extends CharacterBody2D

## Which animation plays on the wizard's aura sprite when the scene starts.
## Change this (or call play_animation) to swap to other animations later.
@export var aura_animation: String = "Aura"

## The line shown when the player runs into the wizard.
@export_multiline var dialogue_line: String = "I am a great wizard. Collect instruments!"

## Portrait shown in the dialogue box. Defaults to the wizard dialogue art.
@export var dialogue_portrait: Texture2D = preload("res://Assets/wizard_dialogue.png")

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

func _ready() -> void:
	play_animation(aura_animation)

## Play any animation on the wizard's sprite by name (e.g. "Aura").
## Call this from other scripts to switch which animation is running.
func play_animation(anim_name: String) -> void:
	if animated_sprite.sprite_frames and animated_sprite.sprite_frames.has_animation(anim_name):
		animated_sprite.play(anim_name)
	else:
		push_warning("Wizard has no animation named '%s'" % anim_name)

func _on_interaction_area_body_entered(body: Node2D) -> void:
	if not _is_player(body):
		return
	var main := get_tree().current_scene
	if main and main.has_method("show_dialogue"):
		main.show_dialogue(dialogue_line, dialogue_portrait)

func _on_interaction_area_body_exited(body: Node2D) -> void:
	if not _is_player(body):
		return
	var main := get_tree().current_scene
	if main and main.has_method("hide_dialogue"):
		main.hide_dialogue()

func _is_player(body: Node2D) -> bool:
	return body.is_in_group("player") or body.name == "Player"
