extends Area2D

var timedout := false
var was_under := false

func _on_body_entered(body: Node) -> void:
	if body.is_in_group("player"):
		body.call("set_swimming", true)


func _on_body_exited(body: Node) -> void:
	if body.is_in_group("player"):
		body.call("set_swimming", false)

func _process(_delta: float) -> void:
	var underwater := Globals.inwater and Globals.under

	if underwater and not was_under:
		$Timer.start()
	elif underwater == false and was_under:
		$Timer.stop()
		$Health.stop()
		timedout = false
		Globals.oxygen = 10

	was_under = underwater

	if underwater:
		if $Timer.time_left >= 10.0:
			Globals.oxygen = 10
		elif $Timer.time_left >= 9.0:
			Globals.oxygen = 9
		elif $Timer.time_left >= 8.0:
			Globals.oxygen = 8
		elif $Timer.time_left >= 7.0:
			Globals.oxygen = 7
		elif $Timer.time_left >= 6.0:
			Globals.oxygen = 6
		elif $Timer.time_left >= 5.0:
			Globals.oxygen = 5
		elif $Timer.time_left >= 4.0:
			Globals.oxygen = 4
		elif $Timer.time_left >= 3.0:
			Globals.oxygen = 3
		elif $Timer.time_left >= 2.0:
			Globals.oxygen = 2
		elif $Timer.time_left >= 1.0:
			Globals.oxygen = 1
		else:
			Globals.oxygen = 0

func _on_timer_timeout() -> void:
	if not Globals.inwater or not Globals.under:
		return

	timedout = true
	if $Health.is_stopped():
		$Health.start()


func _on_health_timeout() -> void:
	if Globals.inwater and Globals.under and timedout:
		if Globals.health <= 0:
			return
		Globals.health -= 1
		%Hurt.play()
