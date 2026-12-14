extends Label
## Tiny HUD that shows how many items are in the persistent inventory.
## Because the count lives in the Game autoload, it stays the same after you
## walk through a door into another scene.

func _process(_delta: float) -> void:
	text = "Instruments: %d" % Game.inventory.count()
