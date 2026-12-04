extends StaticBody2D

func _process(delta: float) -> void:
	if Input.is_action_pressed("altmovement"):
		Globals.itemanimsignal.emit(Globals.direction, "under")
