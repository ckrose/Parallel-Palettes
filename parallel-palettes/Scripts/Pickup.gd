extends Area2D
## A collectible. Touching it adds an item to the persistent Game.inventory,
## then removes itself. Here just to prove inventory survives scene swaps.

@export var item_name: String = "flute"

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		Game.inventory.add(item_name)
		queue_free()
