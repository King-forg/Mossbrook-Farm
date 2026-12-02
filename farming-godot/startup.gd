extends Label

var iformat : float

func _ready() -> void:
	%Controls.hide()
	modulate.a = 0.0
	var tween := create_tween()
	tween.tween_property(self, "modulate:a", 1.0, 0.5)
	tween.tween_interval(2)
	tween.tween_property(self, "modulate:a", 0.0, 0.5)
	await tween.finished
	second()

func second() -> void:
	%Controls.show()
	for i in range(50):
		iformat = (50-i) / 10.0
		await get_tree().create_timer(0.1).timeout
		%Countdown.text = "%.1f" % iformat
		if (iformat - int(iformat)) == 0:
			%click2.play()
	get_tree().change_scene_to_file("res://Coded/tscn_scenes/main_menu.tscn")
