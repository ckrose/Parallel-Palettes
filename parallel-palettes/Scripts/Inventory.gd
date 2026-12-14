class_name Inventory
extends RefCounted

## A plain data class (like a Python class) that holds what the player has
## collected. It is NOT a node — the Game autoload keeps one of these alive for
## the whole play session, so it survives swapping between scenes.

var items: Array[String] = []

func add(item: String) -> void:
	if item not in items:
		items.append(item)

func has(item: String) -> bool:
	return item in items

func count() -> int:
	return items.size()
