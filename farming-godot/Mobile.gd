
extends VBoxContainer

var notmovedkey : bool
var notmovedmob : bool

func _ready() -> void:
	$Mobile/Button.toggled.connect(_on_mobile_pressed)
	$Keyboard/Button.toggled.connect(_on_keyboard_pressed)
	
	$Mobile/Button.set_pressed_no_signal(Globals.inputtype)
	$Keyboard/Button.set_pressed_no_signal(!Globals.inputtype)
	
	_toggle_mobile(Globals.inputtype)
	_toggle_keyboard(!Globals.inputtype)


func _on_mobile_pressed(toggled_on: bool) -> void:
	%click.play()
	
	if toggled_on:
		$Keyboard/Button.set_pressed_no_signal(false)
		_toggle_keyboard(false)
		Globals.inputtype = true
	else:
		Globals.inputtype = false
	
	_toggle_mobile(toggled_on)


func _on_keyboard_pressed(toggled_on: bool) -> void:
	%click.play()
	
	if toggled_on:
		$Mobile/Button.set_pressed_no_signal(false)
		_toggle_mobile(false)
		Globals.inputtype = false
	
	_toggle_keyboard(toggled_on)


func _toggle_mobile(toggled_on: bool) -> void:
	if toggled_on:
		if notmovedmob == false:
			for child in $Mobile.get_children():
				if child is NinePatchRect:
					child.region_rect.position.x += 48
			notmovedmob = true
	else:
		if notmovedmob:
			for child in $Mobile.get_children():
				if child is NinePatchRect:
					child.region_rect.position.x -= 48
			notmovedmob = false


func _toggle_keyboard(toggled_on: bool) -> void:
	if toggled_on:
		if notmovedkey == false:
			for child in $Keyboard.get_children():
				if child is NinePatchRect:
					child.region_rect.position.x += 48
			notmovedkey = true
	else:
		if notmovedkey:
			for child in $Keyboard.get_children():
				if child is NinePatchRect:
					child.region_rect.position.x -= 48
			notmovedkey = false
