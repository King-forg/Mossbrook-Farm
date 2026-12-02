extends VBoxContainer

var notmovedkey : bool = false # false means on for some reason lol
var notmovedmob : bool = false

func _ready() -> void:
	$Mobile/Button.pressed.connect(_on_mobile_pressed)
	$Keyboard/Button.pressed.connect(_on_keyboard_pressed)
	_toggle_mobile(Globals.inputtype)
	_toggle_keyboard(!Globals.inputtype)


func _on_mobile_pressed(toggled_on: bool) -> void:
	%click.play()
	Globals.inputtype = !toggled_on
	_toggle_mobile(!toggled_on)
	_toggle_keyboard(toggled_on)

func _on_keyboard_pressed(toggled_on: bool) -> void:
	%click.play()
	Globals.inputtype = toggled_on
	_toggle_mobile(toggled_on)
	_toggle_keyboard(!toggled_on)


func _toggle_mobile(toggled_on: bool) -> void:
	if toggled_on:
		if notmovedmob == false:
			for child in $Mobile.get_children():
				if child is NinePatchRect:
					child.region_rect.position.x += 48
			notmovedmob = !notmovedmob
	else:
		if notmovedmob:
			for child in $Mobile.get_children():
				if child is NinePatchRect:
					child.region_rect.position.x -= 48
			notmovedmob = !notmovedmob

func _toggle_keyboard(toggled_on: bool) -> void:
	if toggled_on:
		if notmovedkey == false:
			for child in $Keyboard.get_children():
				if child is NinePatchRect:
					child.region_rect.position.x += 48
			notmovedkey = !notmovedkey
	else:
		if notmovedkey:
			for child in $Keyboard.get_children():
				if child is NinePatchRect:
					child.region_rect.position.x -= 48
			notmovedkey = !notmovedkey
