extends Control

const reigonshift = 48.0

func _ready() -> void:
	hide()
	set_state(false)
	starttalkin()
	%Player.can_move = true

func _process(delta: float) -> void:
	if self.visible == true:
		%Player.can_move = false
	else:
		%Player.can_move = true

func set_state(value: bool) -> void:
	for i in find_children("*", "NinePatchRect", true, false):
		if not i.has_meta("orig_reigon"):
			i.set_meta("orig_reigon", i.region_rect)
		var rect: Rect2 = i.get_meta("orig_reigon")
		if not value:
			i.position.y += reigonshift
		i.region_rect = rect

func starttalkin() -> void:
	%Label
