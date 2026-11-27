extends AnimatedSprite2D

var last_direction = "forward"


func _ready() -> void:
	Globals.itemanimsignal.connect(item_animation)
	animation_finished.connect(_on_animation_finished)
	Globals.itemsanim = false


func item_animation(direction: Vector2, itemid: String) -> void:
	if not itemid.ends_with("_sword"):
		return

	Globals.itemsanim = true
	if direction != Vector2.ZERO:
		if abs(direction.x) > abs(direction.y):
			last_direction = "right"
			flip_h = direction.x < 0

		elif direction.y < 0:
			last_direction = "backward"
			flip_h = false

		else:
			last_direction = "forward"
			flip_h = false
	
	var animation_name : String
	
	if itemid == "wooden_sword":
		animation_name = "sword-" + last_direction
	if not sprite_frames.has_animation(animation_name):
		Globals.itemsanim = false
		return

	play(animation_name)


func _on_animation_finished() -> void:
	if animation.begins_with("sword-"):
		Globals.itemsanim = false


func update_animation(direction: Vector2, running: bool) -> void:
	if Globals.itemsanim == false:
		if direction != Vector2.ZERO:

			if abs(direction.x) > abs(direction.y):
				last_direction = "right"
				flip_h = direction.x < 0

			elif direction.y < 0:
				last_direction = "backward"
				flip_h = false

			else:
				last_direction = "forward"
				flip_h = false

			var animation_name = ""

			if running:
				animation_name = "run-" + last_direction
			else:
				animation_name = "walk-" + last_direction

			if animation != animation_name:
				play(animation_name)

		else:
			match last_direction:
				"backward":
					play("idle-backward")
				"forward":
					play("idle-forward")
				"right":
					play("idle-right")
