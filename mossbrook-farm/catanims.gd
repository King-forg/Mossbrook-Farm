extends AnimatedSprite2D

var states : Array = ["Idle", "Wander", "Eat", "Sleep", "StartEat", "Clean", "Startled"]

var lastdirection = "down"
var action = "sit"
var facing_right = false

func change_status(status:String):
	match status:
		"Idle": action = "sit"
		"Wander": action = "walk"
		"Eat": action = "eat"
		"Sleep": action = "sleep"
		"StartEat": action = "starteat"
		"Clean": action = "lick"
		"Startled": action = "run"
	play_action()

func update_animation(direction: Vector2):
	if direction != Vector2.ZERO:
		face_toward(direction)
	play_action()

func face_toward(direction: Vector2):
	if direction == Vector2.ZERO:
		return
	
	if abs(direction.x) > abs(direction.y):
		lastdirection = "left" if direction.x  < 0 else "right"
		facing_right = direction.x > 0
	elif direction.y < 0:
		lastdirection = "up"
	else:
		lastdirection = "down"
		
func play_action():
	var side = lastdirection
	if side == "up":
		side = "backward"
	elif side == "down":
		side = "forward"
		
	var animationname = action + "-" + side
	
	if not sprite_frames.has_animation(animationname):
		animationname = action + "-left"
		if not sprite_frames.has_animation(animationname):
			animationname = action + "-right"
			if not sprite_frames.has_animation(animationname):
				animationname = action + "-forward"
				if not sprite_frames.has_animation(animationname):
					animationname = action + "-backward"
		
	if not sprite_frames.has_animation(animationname):
		return
		
	flip_h = animationname.ends_with("-left") and facing_right
	
	if animation != animationname:
		play(animationname)
