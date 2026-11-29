extends Button

@onready var clicksound: AudioStreamPlayer = %ClickSound

func _ready() -> void:
	%Newsave.hide()

func _on_pressed() -> void:
	%Newsave.show()
	clicksound.play()
	
	
func _input(event: InputEvent) -> void:
	if Input.is_key_pressed(KEY_X) or Input.is_key_pressed(KEY_ESCAPE):
		%Newsave.hide()
