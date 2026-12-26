extends Control

var bars : Array = [["","","","","","",""],[0,0,0,0,0,0,0],["","","","","","",""]]
var data : ItemData
var validslot : Array = ["Slot", "Slot2", "Slot3", "Slot4", "Slot5", "Slot6", "Slot7"]

func _ready() -> void:
	for n in validslot:
		if get_node_or_null("Inner Hotbar/NinePatchRect/Inventory/"+n)== null:
			print("Missing " + str(n) + " at " + str(get_path()))
	$"Inner Hotbar/NinePatchRect/Inventory/Slot".set_item(load("res://Coded/Items/Data/iron/iron_sword.tres"))
	$"Inner Hotbar/NinePatchRect/Inventory/Slot2".set_item(load("res://Coded/Items/Data/iron/iron_pickaxe.tres"))
	$"Inner Hotbar/NinePatchRect/Inventory/Slot3".set_item(load("res://Coded/Items/Data/iron/iron_pickaxe.tres"))
	$"Inner Hotbar/NinePatchRect/Inventory/Slot4".set_item(load("res://Coded/Items/Data/iron/iron_shovel.tres"))
	$"Inner Hotbar/NinePatchRect/Inventory/Slot5".set_item(load("res://Coded/Items/Data/iron/iron_sickle.tres"))
	$"Inner Hotbar/NinePatchRect/Inventory/Slot6".set_item(load("res://Coded/Items/Data/iron/iron_staff.tres"))
	bars[0][0] = $"Inner Hotbar/NinePatchRect/Inventory/Slot".id
	bars[0][1] = $"Inner Hotbar/NinePatchRect/Inventory/Slot2".id
	bars[0][2] = $"Inner Hotbar/NinePatchRect/Inventory/Slot3".id
	bars[0][3] = $"Inner Hotbar/NinePatchRect/Inventory/Slot4".id
	bars[0][4] = $"Inner Hotbar/NinePatchRect/Inventory/Slot5".id
	bars[0][5] = $"Inner Hotbar/NinePatchRect/Inventory/Slot6".id
	bars[1][0] += 1 
	bars[1][1] += 1 
	bars[1][2] += 1 
	bars[1][3] += 1 
	bars[1][4] += 1 
	bars[1][5] += 1 
	bars[2][0] = "res://Coded/Items/Data/iron/iron_sword.tres"
	bars[2][1] = "res://Coded/Items/Data/iron/iron_pickaxe.tres"
	bars[2][2] = "res://Coded/Items/Data/iron/iron_pickaxe.tres"
	bars[2][3] = "res://Coded/Items/Data/iron/iron_shovel.tres"
	bars[2][4] = "res://Coded/Items/Data/iron/iron_sickle.tres"
	bars[2][5] = "res://Coded/Items/Data/iron/iron_staff.tres"

func _process(_delta: float) -> void:
	if self == Hotbars:
		return
	for i in range(7):
		var slot = get_node("Inner Hotbar/NinePatchRect/Inventory/" + validslot[i])
		var path : String = Hotbars.bars[2][i]
		slot.set_item(load(path) if path != "" else null)

func additem(dir: String, dirdata: ItemData) -> bool:
	data = dirdata
	for i in range(7):
		if data.item_id == bars[0][i]:
			if data.max_stack > bars[1][i]:
				bars[1][i] += 1
				return true
	if data.item_id not in bars:
		for i in range(7):
			if bars[0][i] == "":
				if i == 0:
					$"Inner Hotbar/NinePatchRect/Inventory/Slot".set_item(load(dir))
					bars[0][0] = $"Inner Hotbar/NinePatchRect/Inventory/Slot".id
					bars[1][0] += 1
					bars[2][0] = dir
				elif i == 1:
					$"Inner Hotbar/NinePatchRect/Inventory/Slot2".set_item(load(dir))
					bars[0][1] = $"Inner Hotbar/NinePatchRect/Inventory/Slot2".id
					bars[1][1] += 1
					bars[2][1] = dir
				elif i == 2:
					$"Inner Hotbar/NinePatchRect/Inventory/Slot3".set_item(load(dir))
					bars[0][2] = $"Inner Hotbar/NinePatchRect/Inventory/Slot3".id
					bars[1][2] += 1
					bars[2][2] = dir
				elif i == 3:
					$"Inner Hotbar/NinePatchRect/Inventory/Slot4".set_item(load(dir))
					bars[0][3] = $"Inner Hotbar/NinePatchRect/Inventory/Slot4".id
					bars[1][3] += 1
					bars[2][3] = dir
				elif i == 4:
					$"Inner Hotbar/NinePatchRect/Inventory/Slot5".set_item(load(dir))
					bars[0][4] = $"Inner Hotbar/NinePatchRect/Inventory/Slot5".id
					bars[1][4] += 1
					bars[2][4] = dir
				elif i == 5:
					$"Inner Hotbar/NinePatchRect/Inventory/Slot6".set_item(load(dir))
					bars[0][5] = $"Inner Hotbar/NinePatchRect/Inventory/Slot6".id
					bars[1][5] += 1
					bars[2][5] = dir
				elif i == 6:
					$"Inner Hotbar/NinePatchRect/Inventory/Slot7".set_item(load(dir))
					bars[0][6] = $"Inner Hotbar/NinePatchRect/Inventory/Slot7".id
					bars[1][6] += 1
					bars[2][6] = dir
				return true
	return false

func changeslot(slot : int, dir: String) -> void:
	if ResourceLoader.exists(dir) and slot >= 1 and slot <= 7:
		if slot == 1:
			$"Inner Hotbar/NinePatchRect/Inventory/Slot".set_item(load(dir))
		elif slot == 2:
			$"Inner Hotbar/NinePatchRect/Inventory/Slot2".set_item(load(dir))
		elif slot == 3:
			$"Inner Hotbar/NinePatchRect/Inventory/Slot3".set_item(load(dir))
		elif slot == 4:
			$"Inner Hotbar/NinePatchRect/Inventory/Slot4".set_item(load(dir))
		elif slot == 5:
			$"Inner Hotbar/NinePatchRect/Inventory/Slot5".set_item(load(dir))
		elif slot == 6:
			$"Inner Hotbar/NinePatchRect/Inventory/Slot6".set_item(load(dir))
		else:
			$"Inner Hotbar/NinePatchRect/Inventory/Slot7".set_item(load(dir))
		bars[0][slot - 1] = load(dir).item_id
		bars[1][slot - 1] = 1
