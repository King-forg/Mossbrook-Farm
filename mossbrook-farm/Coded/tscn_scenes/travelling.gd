extends Label

var load := true

func _ready() -> void:
	while load:
		self.text = "Loading."
		await get_tree().create_timer(0.5).timeout
		self.text = "Loading.."
		await get_tree().create_timer(0.5).timeout
		self.text = "Loading..."
		await get_tree().create_timer(0.5).timeout
		self.text = "Loading...."
		await get_tree().create_timer(0.5).timeout
		self.text = "Loading....."
		await get_tree().create_timer(0.5).timeout
		self.text = "Loading......"
		await get_tree().create_timer(0.5).timeout
		
