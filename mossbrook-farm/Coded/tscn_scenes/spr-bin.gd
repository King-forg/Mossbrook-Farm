extends Button

var bin := false

func _ready() -> void:
	$NinePatchRect.hide()
	bin = false

func _init():
	set("visible", Globals.inputtype)
	print("Set visible")

func _on_toggled(bin: bool) -> void:
	print("toggled", bin)
	if bin:
		$NinePatchRect.show()
		Input.action_press("run")
	else:
		$NinePatchRect.hide()
		Input.action_release("run")
