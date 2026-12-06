extends TouchScreenButton

func _init():
	set("visible", Globals.inputtype)
	print("Set visible")

func _on_pressed() -> void:
	if Globals.inwater == false:
		Input.action_press("buttonclick")
		
