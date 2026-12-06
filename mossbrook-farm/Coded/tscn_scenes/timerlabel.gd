extends Label

func _process(delta: float) -> void:
	self.text = str(round($Timer.time_left)) + "s"
