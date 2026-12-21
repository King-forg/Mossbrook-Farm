extends Control

## Dialogue box that reads dialogue lines from a dialogue resource.

## Usage:
##   $DialogueBox.loadfile(preload("res://Coded/Dialogue/dialoguesample.tres"))
##   $DialogueBox.play("Random_Greetings")
##   await $DialogueBox.dialogue_ended

const NPCs := { "Blacksmith": { "name" : "Alaric", "photopath": "res://Farm RPG/Character/NPC'S/Blacksmith/Premade/Alaric/Blacksmith aseprite.png", "dialogue": "dialoguesample"},
				"Chef":       { "name" : "Gaston", "photopath": "res://Farm RPG/Character/NPC'S/Chef/Premade/Gaston/Chef Portrait.png", "dialogue": "dialoguesample"},
				"mermaid":    { "name" : "Aquina", "photopath": "res://Farm RPG/Character/NPC'S/Mermaid/Premade/Aquina/Portrait.png", "dialogue": "dialoguesample"},
				"pirate":     { "name" : "Jack",   "photopath": "res://Farm RPG/Character/NPC'S/Pirate/Premade/Jack/Pirate Portrait.png", "dialogue": "dialoguesample"}}

signal linefinished
signal choicemade(index: int, text: String)
signal requestadvance
signal dialogueend(group: String)

@export var cps := 30.0
@export var defaultemote := "normal"
@export var npcname := ""
@export var sheetpath := "res://Farm RPG/Character/NPC'S/%s/Premade/%s/%s aseprite.png"
@export var framesize := Vector2(64,64)
@export var columns := 4

@onready var box: NinePatchRect = $Face
@onready var label: Label = $Face/Dialogue
@onready var choicecontainer: VBoxContainer = $Choices
@onready var sel: VBoxContainer = $Selections

# script data
var groups := {} # groupname - array
var declared := {} # e.g. "emote" - PackedStringArray of allowed vallues
# entry = {"text": String, "responses": {choice_index: String}}

# playback state
var commands := {} #char index - array of command strings
var choices: Array[String] = []
var total := 0
var shown := 0.0
var pauseleft := 0.0
var typing := false

var choicerx := RegEx.create_from_string("\\{([^}]*)\\}")
var answerrx := RegEx.create_from_string("^ans(\\d+)\\s*#\\s*(.*)$")
var headerrx := RegEx.create_from_string("^###\\s*(\\w+)\\s*-\\s*\\[(.*)\\]\\s*$")

func _ready() -> void:
	choicecontainer.hide()
	label.gui_input.connect(_on_dialogue_gui_input)
	for i in choicecontainer.get_child_count():
		var button := choicecontainer.get_child(i) as Button
		if button == null:
			continue
		button.pressed.connect(_on_choice_pressed.bind(i))
		for control_node in button.find_children("*", "Control", true, false):
			var decoration_control := control_node as Control
			decoration_control.mouse_filter = Control.MOUSE_FILTER_IGNORE
		button.hide()
	for selection_label in sel.get_children():
		var selection_control := selection_label as Control
		selection_control.mouse_filter = Control.MOUSE_FILTER_IGNORE
	sel.hide()
	
func loadfile(dialogue: Resource) -> bool:
	groups.clear()
	declared.clear()
	if dialogue == null:
		push_error("Dialogue resource is missing.")
		return false
	var dialogue_lines: PackedStringArray = dialogue.get("lines")
	var group := ""
	var entry = null
	for raw_line: String in dialogue_lines:
		var line: String = raw_line.strip_edges()
		if line.is_empty():
			continue
		if line.begins_with("###"):
			var header := headerrx.search(line)
			if header:
				var values  := PackedStringArray()
				for i in header.get_string(2).split(","):
					values.append(i.strip_edges())
				declared[header.get_string(1)] = values
				
		elif line.begins_with("##"):
			group = line.substr(2).strip_edges()
			groups[group] = []
			entry = null
		
		elif line.begins_with("#"):
			if not groups.has(group):
				groups[group] = []
			entry = {"text": line.substr(1).strip_edges(), "responses": {}}
			groups[group].append(entry)
			
		else:
			var answer := answerrx.search(line)
			if answer and entry != null:
				var reply := choicerx.sub(answer.get_string(2), "", true).strip_edges()
				entry["responses"][int(answer.get_string(1))-1] =reply
	print("loaded dialogue groups: ", groups.keys())
	return true

#playgroup

## groups starting with Random_ play any random one
## all other groups say the entries in order

func play(groupname: String, id: String) -> void:
	if not groups.has(groupname):
		push_error("Dialogue group not found" + groupname)
		return
	
	if not NPCs.has(id):
		push_error("Id not found" + id)
		return
	
	setnpc(id)
	
	var entries: Array = groups[groupname]
	if groupname.begins_with("Random_"):
		entries = [entries.pick_random()]
	
	get_parent().show()
	for ent in entries:
		await playentry(ent)
	dialogueend.emit(groupname)
	get_parent().hide()
	print("Playing dialogue group: ", groupname)

func playentry(ent: Dictionary) -> void:
	setemote(defaultemote)
	showline(ent["text"])
	await linefinished
	if choices.size() > 0:
		var result :Array = await choicemade
		var ids: int = result[0]
		if ent["responses"].has(ids):
			showline(ent["responses"][ids])
			await linefinished
			await requestadvance
	else:
		await requestadvance
		
# the typewriter style text writing

func showline(rawtext: String) -> void:
	commands.clear()
	choices.clear()
	clearchoicebuttons()
	
	# {choices}
	for choi in choicerx.search_all(rawtext):
		choices.append(choi.get_string(1).strip_edges())
	var text := choicerx.sub(rawtext, "", true).strip_edges()
	
	#[commands] and remember next char index
	var clean := ""
	var word := 0
	while word < text.length():
		if text[word] == "[":
			var end := text.find("]", word)
			if end != -1:
				var ids := clean.length()
				if not commands.has(ids):
					commands[ids] = []
				commands[ids].append(text.substr(word + 1, end - word - 1))
				word = end +1
				continue
		clean += text[word]
		word += 1
	label.text = clean
	label.visible_characters = 0
	total = clean.length()
	shown = 0.0
	pauseleft = 0.0
	typing = true
	if total == 0:
		finish.call_deferred()
		
func _process(delta: float) -> void:
	Globals.typing = typing
	if not typing:
		return
	if pauseleft > 0.0:
		pauseleft -= delta
		return
	shown += delta * cps
	while typing and label.visible_characters < int(shown):
		runcommands(label.visible_characters)
		if pauseleft > 0.0:
			shown = float(label.visible_characters)
			return
			
		label.visible_characters +=1
		if label.visible_characters >= total:
			finish()
			
func _unhandled_input(event: InputEvent) -> void:
	if not event.is_action_pressed("ui_accept") and not event.is_action_pressed("interact"):
		return
	if typing:
		#skips to end of line
		pauseleft = 0.0
		while typing:
			runcommands(label.visible_characters)
			label.visible_characters += 1
			if label.visible_characters >= total:
				finish()
		get_viewport().set_input_as_handled()
	elif not choicecontainer.visible:
		requestadvance.emit()
		get_viewport().set_input_as_handled()
		
func finish() -> void:
	if not typing:
		return
	label.visible_characters = -1
	runcommands(total) # commands at end of line
	typing = false
	if choices.size() > 0:
		buildchoices()
	linefinished.emit()
	
# commands

func runcommands(ids: int) -> void:
	if not commands.has(ids):
		return
	for cmd in commands[ids]:
		var parts: PackedStringArray = cmd.split("-", true, 1)
		var cmdname: String = parts[0].strip_edges()
		var args : String = parts[1].strip_edges() if parts.size() > 1 else ""
		match cmdname:
			"emote":
				setemote(args)
			"pause":
				pauseleft = args.to_float()
			"speed":
				cps = args.to_float()
			_:
				push_warning("unk dia command")
	commands.erase(ids)
		
func setnpc(npc :String) -> void:
	if not NPCs.has(npc):
		push_error("npcid not found" + npc)
		return
	
	var npcdata: Dictionary = NPCs[npc]
	var path: String = npcdata["photopath"]
	if not ResourceLoader.exists(path):
		push_error("npcportrait not found" + path)
		return
	
	var portrait := load(path) as Texture2D
	if portrait == null:
		push_error("couldnt load portrait" + path)
		return
	
	npcname= npcdata["name"]
	box.texture = portrait
	setemote(defaultemote)
	
func setemote(emotename: String) -> void:
	if box.texture == null:
		return
	var list: PackedStringArray = declared.get("emote", PackedStringArray())
	var frame := list.find(emotename)
	if frame == -1:
		push_warning("emote is not in emote list")
		frame = 0
	var col := frame % columns
	var row := floori(float(frame) / columns)
	box.region_rect = Rect2(Vector2(col, row) * framesize, framesize)
	
#choices

func buildchoices() -> void:
	var count := choicecontainer.get_child_count()
	if choices.size() > count:
		push_warning("not enough buttons")
	for i in count:
		var button := choicecontainer.get_child(i) as Button
		var selectbox := sel.get_child(i) as Label
		if sel == null:
			continue
		if button == null:
			continue
		if i < choices.size():
			selectbox.text = choices[i]
			button.show()
			selectbox.show()
		else:
			button.hide()
			selectbox.hide()
		sel.show()
		choicecontainer.show()
		
	choicecontainer.show()

func _on_choice_pressed(index: int) -> void:
	var picked := choices[index]
	clearchoicebuttons()
	choicecontainer.hide()
	choicemade.emit(index, picked)
	
func clearchoicebuttons() -> void:
	for button in choicecontainer.get_children():
		button.hide()
		sel.hide()


func _on_dialogue_gui_input() -> void:
	if typing:
		#skips to end of line
		pauseleft = 0.0
		while typing:
			runcommands(label.visible_characters)
			label.visible_characters += 1
			if label.visible_characters >= total:
				finish()
		get_viewport().set_input_as_handled()
		finish()
	elif not choicecontainer.visible:
		requestadvance.emit()
		get_viewport().set_input_as_handled()
