extends Node

#copied in from claude

const IRON := "res://Coded/Items/Data/iron/"

# [item ids], [amounts], [file paths]
var bars : Array = [
	["","","","","","",""],
	[1,1,1,1,1,1,0],
	[IRON + "iron_sword.tres", IRON + "iron_pickaxe.tres", IRON + "iron_pickaxe.tres", IRON + "iron_shovel.tres", IRON + "iron_sickle.tres", IRON + "iron_staff.tres", ""]
]

func _ready() -> void:
	for i in range(7):
		if bars[2][i] != "":
			bars[0][i] = load(bars[2][i]).item_id

func additem(dir: String, dirdata: ItemData) -> bool:
	for i in range(7):
		if dirdata.item_id == bars[0][i] and bars[1][i] < dirdata.max_stack:
			bars[1][i] += 1
			return true
	for i in range(7):
		if bars[0][i] == "":
			bars[0][i] = dirdata.item_id
			bars[1][i] = 1
			bars[2][i] = dir
			return true
	return false

func changeslot(slot : int, dir: String) -> void:
	if ResourceLoader.exists(dir) and slot >= 1 and slot <= 7:
		bars[0][slot - 1] = load(dir).item_id
		bars[1][slot - 1] = 1
		bars[2][slot - 1] = dir
