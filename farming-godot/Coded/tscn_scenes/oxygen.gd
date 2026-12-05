extends MarginContainer

const SAVE_PATH := "user://userinfo.json"

var newoxygen: int
var oxygen: int

@onready var oxygen10 = get_node("Bar/BarVal/100")
@onready var oxygen9 = get_node("Bar/BarVal/90")
@onready var oxygen8 = get_node("Bar/BarVal/80")
@onready var oxygen7 = get_node("Bar/BarVal/70")
@onready var oxygen6 = get_node("Bar/BarVal/60")
@onready var oxygen5 = get_node("Bar/BarVal/50")
@onready var oxygen4 = get_node("Bar/BarVal/40")
@onready var oxygen3 = get_node("Bar/BarVal/30")
@onready var oxygen2 = get_node("Bar/BarVal/20")
@onready var oxygen1 = get_node("Bar/BarVal/10")
@onready var oxygen0 = get_node("Bar/BarVal/0")

func _ready() -> void:
	oxygen = Globals.oxygen
	oxygenchange(oxygen)

func fileread() -> void:
	var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
	if file:
		var jsonstring = file.get_as_text()
		var json = JSON.new()
		var error = json.parse(jsonstring)
		if error == OK:
			var data_recieved = json.data
			if typeof(data_recieved) == TYPE_DICTIONARY:
				var oxygen = data_recieved["oxygen"]
				newoxygen = oxygen			
			else:
				var data_to_send = {
					"oxygen": 100
				}	
				var json_string = JSON.stringify(data_to_send)
				file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
				file.store_string(json_string)
				file.close()

func filewrite(place,data) -> void:
	var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
	if file:
		var save_game = FileAccess.open(SAVE_PATH,FileAccess.READ)
		var json = JSON.new()
		json.parse(save_game.get_as_text())
		save_game.close()
		var current_scene_dict = json.data
		current_scene_dict[place] = data
		save_game = FileAccess.open(SAVE_PATH,FileAccess.WRITE)
		save_game.store_line(JSON.stringify(current_scene_dict))
		save_game.close()

func oxygenchange(oxygennum) -> void:
	if oxygennum == 0:
		oxygen10.hide()
		oxygen9.hide()
		oxygen8.hide()
		oxygen7.hide()
		oxygen6.hide()
		oxygen5.hide()
		oxygen4.hide()
		oxygen3.hide()
		oxygen2.hide()
		oxygen1.hide()
		oxygen0.show() 
		
	elif oxygennum == 1:
		oxygen10.hide()
		oxygen9.hide()
		oxygen8.hide()
		oxygen7.hide()
		oxygen6.hide()
		oxygen5.hide()
		oxygen4.hide()
		oxygen3.hide()
		oxygen2.hide()
		oxygen1.show()
		oxygen0.show()
		
	elif oxygennum == 2:
		oxygen10.hide()
		oxygen9.hide()
		oxygen8.hide()
		oxygen7.hide()
		oxygen6.hide()
		oxygen5.hide()
		oxygen4.hide()
		oxygen3.hide()
		oxygen2.show()
		oxygen1.show()
		oxygen0.show()

	elif oxygennum == 3:
		oxygen10.hide()
		oxygen9.hide()
		oxygen8.hide()
		oxygen7.hide()
		oxygen6.hide()
		oxygen5.hide()
		oxygen4.hide()
		oxygen3.show()
		oxygen2.show()
		oxygen1.show()
		oxygen0.show()

	elif oxygennum == 4:
		oxygen10.hide()
		oxygen9.hide()
		oxygen8.hide()
		oxygen7.hide()
		oxygen6.hide()
		oxygen5.hide()
		oxygen4.show()
		oxygen3.show()
		oxygen2.show()
		oxygen1.show()
		oxygen0.show()

	elif oxygennum == 5:
		oxygen10.hide()
		oxygen9.hide()
		oxygen8.hide()
		oxygen7.hide()
		oxygen6.hide()
		oxygen5.show()
		oxygen4.show()
		oxygen3.show()
		oxygen2.show()
		oxygen1.show()
		oxygen0.show()

	elif oxygennum == 6:
		oxygen10.hide()
		oxygen9.hide()
		oxygen8.hide()
		oxygen7.hide()
		oxygen6.show()
		oxygen5.show()
		oxygen4.show()
		oxygen3.show()
		oxygen2.show()
		oxygen1.show()
		oxygen0.show()

	elif oxygennum == 7:
		oxygen10.hide()
		oxygen9.hide()
		oxygen8.hide()
		oxygen7.show()
		oxygen6.show()
		oxygen5.show()
		oxygen4.show()
		oxygen3.show()
		oxygen2.show()
		oxygen1.show()
		oxygen0.show()

	elif oxygennum == 8:
		oxygen10.hide()
		oxygen9.hide()
		oxygen8.show()
		oxygen7.show()
		oxygen6.show()
		oxygen5.show()
		oxygen4.show()
		oxygen3.show()
		oxygen2.show()
		oxygen1.show()
		oxygen0.show()

	elif oxygennum == 9:
		oxygen10.hide()
		oxygen9.show()
		oxygen8.show()
		oxygen7.show()
		oxygen6.show()
		oxygen5.show()
		oxygen4.show()
		oxygen3.show()
		oxygen2.show()
		oxygen1.show()
		oxygen0.show()

	elif oxygennum == 10:
		oxygen10.show()
		oxygen9.show()
		oxygen8.show()
		oxygen7.show()
		oxygen6.show()
		oxygen5.show()
		oxygen4.show()
		oxygen3.show()
		oxygen2.show()
		oxygen1.show()
		oxygen0.show()

func _process(delta: float) -> void:
	if Globals.oxygen != oxygen:
		oxygen = Globals.oxygen
		oxygenchange(oxygen)
