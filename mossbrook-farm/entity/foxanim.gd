extends AnimatedSprite2D

var lastdirection := "down"
var status := "Idle"

func changestatus(new_status: String) -> void:
	status = new_status

func updateanim(direction: Vector2) -> void:
	if direction != Vector2.ZERO:
		if abs(direction.x) > abs(direction.y):
			lastdirection = "left" if direction.x < 0 else "right"
		elif direction.y < 0:
			lastdirection = "up"
		else:
			lastdirection = "down"

	flip_h = lastdirection == "right"
	var animation_direction = "left" if lastdirection == "right" else lastdirection
	var animationname: String

	match status:
		"Idle":
			animationname = "sit-" + animation_direction
			if not sprite_frames.has_animation(animationname):
				animationname = "sit-down"
		"Wander":
			animationname = "walk-" + animation_direction
		"Flee":
			animationname = "run-" + animation_direction
		"Sleep":
			animationname = "sleep"
		_:
			return

	if sprite_frames.has_animation(animationname) and animation != animationname:
		play(animationname)
