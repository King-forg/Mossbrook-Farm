extends AnimatedSprite2D

var last_direction = "forward"


func _ready() -> void:
	Globals.itemanimsignal.connect(item_animation)
	animation_finished.connect(_on_animation_finished)
	Globals.itemsanim = false


const itemanims := {
	"iron_sword": "sword",
	"iron_axe": "axe",
	"iron_pickaxe": "pickaxe",
	"iron_shovel": "shovel",
	"iron_sickle": "sickle",
	"iron_staff": "staff"
}

func item_animation(direction: Vector2, itemid: String) -> void:
	if not itemanims.has(itemid):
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
	
	if itemid == "iron_sword":
		animation_name = "sword-" + last_direction
	elif itemid == "iron_axe":
		animation_name = "axe-" + last_direction
	elif itemid == "iron_pickaxe":
		animation_name = "pickaxe-" + last_direction
	elif itemid == "iron_sickle":
		animation_name = "sickle-" + last_direction
	elif itemid == "iron_staff":
		animation_name = "staff-" + last_direction
	elif itemid == "iron_shovel":
		animation_name = "shovel-" + last_direction
		
		
	if not sprite_frames.has_animation(animation_name):
		Globals.itemsanim = false
		return

	play(animation_name)


func _on_animation_finished() -> void:
	var prefix := String(animation).get_slice("-", 0)
	if itemanims.values().has(prefix):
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
