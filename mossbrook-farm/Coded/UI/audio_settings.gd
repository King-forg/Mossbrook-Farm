extends Control

@onready var sliders := {
	"Master": $InGameMenu/MainInGameMenu/VBoxContainer/Light/Scrollbars/Master/Slider/NinePatchRect2/HSlider,
	"Footstep": $InGameMenu/MainInGameMenu/VBoxContainer/Light/Scrollbars/Footstep/Slider/NinePatchRect2/HSlider,
	"Music": $InGameMenu/MainInGameMenu/VBoxContainer/Light/Scrollbars/Music/Slider/NinePatchRect2/HSlider,
	"SFX": $InGameMenu/MainInGameMenu/VBoxContainer/Light/Scrollbars/SFX/Slider/NinePatchRect2/HSlider,
	"Other": $InGameMenu/MainInGameMenu/VBoxContainer/Light/Scrollbars/Other/Slider/NinePatchRect2/HSlider,
}

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_WHEN_PAUSED
	for busname in sliders:
		var busindex := AudioServer.get_bus_index(busname)
		if busindex == -1:
			push_error("Bus not found" + busname)
			continue
		
		var slider : HSlider =sliders[busname]
		slider.value = db_to_linear(AudioServer.get_bus_volume_db(busindex))
		slider.value_changed.connect(_on_volume_changed.bind(busname))

func _on_volume_changed(vol: float, busname: String) -> void:
	var busindex := AudioServer.get_bus_index(busname)
	if busindex == -1:
		push_error("Bus not found" + busname)
		return
	
	AudioServer.set_bus_volume_db(
		busindex,
		-80 if vol <= 0.0 else linear_to_db(vol)
	)
