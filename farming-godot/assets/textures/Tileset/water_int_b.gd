extends Area2D

var inarea := false

func _process(delta: float) -> void:
	if inarea == true:
		if Globals.staffactive:
			if Globals.inputtype == false:
				if Input.is_action_just_pressed("Click"):
					stuff()
			else:
				if Input.is_action_just_pressed("buttonclick"):
					if Globals.itemid == "iron_staff":
						stuff()
			

func stuff():
	%Player.can_move = false
	Globals.itemanimsignal.emit(Globals.direction,"iron_staff")
	var vel := 1.0
	for i in range(35):
		%Player.position.y -= 2 * vel
		vel -= 0.005
		await get_tree().create_timer(0.02).timeout
	%Player.can_move = true


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		inarea = true

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		inarea = false
