extends Area2D

var inarea := false

func _process(delta: float) -> void:
	if Input.is_action_pressed("altmovement"):
		Globals.itemanimsignal.emit(Globals.direction, "under")
	if inarea == true:
		if Input.is_action_just_pressed("jump"):
			%Player.can_move = false
			Globals.direction = Vector2(0,1)
			var vel := 1.0
			for i in range(40):
				%Player.position.y -= 1 * vel
				vel -= 0.001
				await get_tree().create_timer(0.02).timeout
			$Splash.play()
			%Player.position.y -= 1 * vel
			vel -= 0.1
			await get_tree().create_timer(0.02).timeout
			%Player.position.y -= 1 * vel
			vel -= 0.1
			await get_tree().create_timer(0.02).timeout
			%Player.can_move = true


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		inarea = true

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		inarea = false
