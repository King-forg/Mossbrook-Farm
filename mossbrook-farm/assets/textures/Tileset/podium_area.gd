extends Area2D

var inside := false
var podiumdone := false

func _process(delta: float) -> void:
	if inside:
		if Input.is_action_just_pressed("interact"):
			if Gemglobal.findtotal() == 6:
				if podiumdone == false:
					podiumdone = true
					suspension()

func suspension() -> void:
	var bus := AudioServer.get_bus_index("Music")

	var set_music_db := func(db: float) -> void:
		AudioServer.set_bus_volume_db(bus, db)

	create_tween().tween_method(set_music_db, 0.0, -80.0, 1.0)

	%notification.suspense()
	$Suspense.play()
	await get_tree().create_timer(2.0).timeout
	$AnimationPlayer.play("Passage")
	await get_tree().create_timer(5.0).timeout

	create_tween().tween_method(set_music_db, -80.0, 0.0, 1.0)

func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		inside = true


func _on_body_exited(body: Node2D) -> void:
	if body is Player:
		inside = false
