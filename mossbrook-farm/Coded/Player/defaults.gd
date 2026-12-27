extends Control

# moved a bunch of stuff to another file using claude

var validslot : Array = ["Slot", "Slot2", "Slot3", "Slot4", "Slot5", "Slot6", "Slot7"]

func _ready() -> void:
	for n in validslot:
		if get_node_or_null("Inner Hotbar/NinePatchRect/Inventory/" + n) == null:
			print("Missing " + str(n) + " at " + str(get_path()))

func _process(_delta: float) -> void:
	for i in range(7):
		var slot = get_node("Inner Hotbar/NinePatchRect/Inventory/" + validslot[i])
		var path : String = Hotbars.bars[2][i]
		slot.set_item(load(path) if path != "" else null)
