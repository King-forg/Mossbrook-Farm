
extends Label

var iformat : float
var scene_tree : SceneTree

func _ready() -> void:
	scene_tree = get_tree()
	%Controls.hide()
	modulate.a = 0.0
	var tween := create_tween()
	tween.tween_property(self, "modulate:a", 1.0, 0.5)
	tween.tween_interval(2)
	tween.tween_property(self, "modulate:a", 0.0, 0.5)
	await tween.finished
	if not is_inside_tree():
		return
	second()


func second() -> void:
	%Controls.show()
	var start_time := Time.get_ticks_msec()
	var last_second : int = 5
	while true:
		if not is_inside_tree():
			return
		iformat = maxf(5.0 - (Time.get_ticks_msec() - start_time) / 1000.0, 0.0)
		%Countdown.text = "%.1f" % iformat
		if int(ceil(iformat)) < last_second:
			last_second = int(ceil(iformat))
			%click2.play()
		if iformat <= 0.0:
			break
		await scene_tree.process_frame
	%Countdown.text = "0.0"
	scene_tree.change_scene_to_file("res://Coded/tscn_scenes/main_menu.tscn")
