extends ColorRect

var selected: int = 7

func selectedhotbar(selection: int) -> void:
	selected = selection

func signalanimation() -> void:
	var slot: InventorySlot
	match selected:
		1:
			slot = %Inventory/Slot
		2:
			slot = %Inventory/Slot2
		3:
			slot = %Inventory/Slot3
		4:
			slot = %Inventory/Slot4
		5:
			slot = %Inventory/Slot5
		6:
			slot = %Inventory/Slot6
		7:
			slot = %Inventory/Slot7
		_:
			return
	if slot.item_data == null:
		return

	Globals.itemanimsignal.emit(Globals.direction, slot.item_data.item_id)

func _on_gui_input(event: InputEvent) -> void:
	if Globals.inputtype == false:
		if event is InputEventMouseButton:
			if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
				signalanimation()
	elif Globals.inputtype:
		if Input.is_action_pressed("buttonclick"):
			signalanimation()
