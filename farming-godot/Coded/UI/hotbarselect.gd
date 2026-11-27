
extends NinePatchRect

@onready var selection:= 1
@onready var selectpos: Vector2 = self.position
var nextpos: Vector2


func _ready() -> void:
	selection = 7
	await get_tree().process_frame
	selectpos = position
	saveid(selection)
	 # Later on i will make this reference the json
	

var tween: Tween

func smooth_transition(target: Vector2, duration: float) -> void:
	if tween:
		tween.kill()
	tween = create_tween()
	tween.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "position", target, duration)

@onready var colour_rect = %ColorRect

func saveid(selection: int) -> void:
	if selection != null:
		colour_rect.selectedhotbar(selection)

func scrolldown(nextpos):
	smooth_transition(nextpos, 0.2)
	selection = selection + 1
	saveid(selection)
	selectpos = nextpos


func scrollup(nextpos):
	smooth_transition(nextpos, 0.2)
	selection = selection - 1
	saveid(selection)
	selectpos = nextpos


func _input(event):
	if event.is_action_pressed("scroll_up"):
		if selection > 1:
			if selection == 2:
				nextpos = Vector2(selectpos.x - 40, selectpos.y)
			elif selection == 3:
				nextpos = Vector2(selectpos.x - 40, selectpos.y)
			elif selection == 4:
				nextpos = Vector2(selectpos.x - 40, selectpos.y)
			elif selection == 5:
				nextpos = Vector2(selectpos.x - 40, selectpos.y)
			elif selection == 6:
				nextpos = Vector2(selectpos.x - 40, selectpos.y)
			elif selection == 7:
				nextpos = Vector2(selectpos.x - 40, selectpos.y)

			scrollup(nextpos)

	if event.is_action_pressed("scroll_down"):
		if selection < 7:
			if selection == 1:
				nextpos = Vector2(selectpos.x + 40, selectpos.y)
			elif selection == 2:
				nextpos = Vector2(selectpos.x + 40, selectpos.y)
			elif selection == 3:
				nextpos = Vector2(selectpos.x + 40, selectpos.y)
			elif selection == 4:
				nextpos = Vector2(selectpos.x + 40, selectpos.y)
			elif selection == 5:
				nextpos = Vector2(selectpos.x + 40, selectpos.y)
			elif selection == 6:
				nextpos = Vector2(selectpos.x + 40, selectpos.y)

			scrolldown(nextpos)
