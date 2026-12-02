extends TouchScreenButton

func _process(delta: float) -> void:
	set("visible", Globals.inputtype)
