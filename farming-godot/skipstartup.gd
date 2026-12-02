extends Button

var iformat : float

func _on_pressed() -> void:
	%Label.hide()
	%Controls.show()
	for i in range(50):
		iformat = (50-i) / 10.0
		await get_tree().create_timer(0.1).timeout
		%Countdown.text = "%.1f" % iformat
	get_tree().change_scene_to_file("res://Coded/tscn_scenes/main_menu.tscn")
