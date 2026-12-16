extends AnimatedSprite2D

var last_driection = "down"

# Called when the node enters the scene tree for the first time.
func update_animation(direction: Vector2):
	
	if direction != Vector2.ZERO:
		
		if abs(direction.x) > abs(direction.y):
			last_driection = "right" if direction.y < 0 else "left"
			
		else:
			last_driection = "right"
		
		flip_h = direction.x > 0

		
		var animationname = "walk-" + last_driection
		
		if sprite_frames.has_animation(animationname):
			play(animationname)

		elif direction.x != 0 and sprite_frames.has_animation("walk-left"):
			play("walk-left")
		
		elif sprite_frames.has_animation("walk-right"):
			play("walk-right")
			
	else:
		stop()
		frame = 0
