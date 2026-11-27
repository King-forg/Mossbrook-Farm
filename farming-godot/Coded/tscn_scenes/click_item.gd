extends ColorRect

var selected : int

func selectedhotbar(selection: int):
	selected = selection

func signalanimation():
	var itemid : String
	if selected == 1:
		itemid = %"Inventory/Slot/Itemname".text
	elif selected == 2:
		itemid = %"Inventory/Slot2/Itemname".text
	elif selected == 3:
		itemid = %"Inventory/Slot3/Itemname".text
	elif selected == 4:
		itemid = %"Inventory/Slot4/Itemname".text
	elif selected == 5:
		itemid = %"Inventory/Slot5/Itemname".text
	elif selected == 6:
		itemid = %"Inventory/Slot6/Itemname".text
	elif selected == 7:
		itemid = %"Inventory/Slot7/Itemname".text
	else:
		itemid = %"Inventory/Slot7/Itemname".text
		

func _on_gui_input(event: InputEvent):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			signalanimation()
