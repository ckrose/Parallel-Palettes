extends Node
## Autoload singleton, registered as "Game" (see project.godot [autoload]).
## It is always loaded and never freed, so anything stored here persists across
## scene swaps between the overworld (platformer) and building interiors (iso).
##
## Call Game.change_scene(...) from a door to travel between worlds.

## The player's collected items. Lives here so it survives changing scenes.
var inventory := Inventory.new()

var _next_spawn: String = ""

## Swap to another world scene and place the player at the named Marker2D.
func change_scene(scene_path: String, spawn_point: String = "") -> void:
	_next_spawn = spawn_point
	get_tree().change_scene_to_file(scene_path)
	# change_scene_to_file swaps on an idle frame; wait for the new scene,
	# then drop the player onto its spawn marker.
	await get_tree().process_frame
	await get_tree().process_frame
	_place_player_at_spawn()

func _place_player_at_spawn() -> void:
	if _next_spawn.is_empty():
		return
	var scene := get_tree().current_scene
	if scene == null:
		return
	var marker := scene.find_child(_next_spawn, true, false)
	var player := scene.find_child("Player", true, false)
	if marker and player:
		player.global_position = marker.global_position
