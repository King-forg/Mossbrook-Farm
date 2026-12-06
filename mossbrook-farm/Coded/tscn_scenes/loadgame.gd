extends Button

var _js_callback: JavaScriptObject

func _on_pressed() -> void:
	if OS.has_feature("web"):
		webpickfile()
	else:
		var path := "user://savefile.json"
		if not FileAccess.file_exists(path):
			return
		applysave(FileAccess.get_file_as_string(path))

func webpickfile() -> void:
	_js_callback = JavaScriptBridge.create_callback(onjsread)
	JavaScriptBridge.eval("""
		window.godotPickSave = function(cb) {
			const input = document.createElement('input');
			input.type = 'file';
			input.accept = '.json,application/json';
			input.onchange = () => {
				const file = input.files[0];
				if (!file) return;
				const reader = new FileReader();
				reader.onload = () => cb(reader.result);
				reader.readAsText(file);
			};
			input.click();
		};
	""", true)

	var window := JavaScriptBridge.get_interface("window")
	window.godotPickSave(_js_callback)

func onjsread(args: Array) -> void:
	applysave(str(args[0]))

func applysave(text: String) -> void:
	var data = JSON.parse_string(text)
	if typeof(data) != TYPE_DICTIONARY:
		return
	GameState.load_from_dict(data)
