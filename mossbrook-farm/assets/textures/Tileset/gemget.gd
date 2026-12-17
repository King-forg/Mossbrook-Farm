extends Area2D

@onready var entered := false
@onready var gemname: String = str(name)
@onready var notificationtext : String
@onready var compl : String
@onready var found := false
@onready var playing := false

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _process(delta: float) -> void:
	if entered:
		if Input.is_action_just_pressed("interact"):
			if playing:
				return
			playing = true
			if found == false:
				Gemglobal.gemnamer(gemname, true)
				%Shine.play()
				if Gemglobal.findtotal() == 6:
					compl = "Done!"
				elif Gemglobal.findtotal() > 4:
					compl = "Almost there!"
				else:
					compl = "Keep it up!"
				notificationtext = (str(Gemglobal.findtotal())+"/6 gems found! "+compl) 
			else:
				notificationtext = ("You already found this one...")
			%notification.notify(notificationtext)
			await %notification
			found = true
			playing = false
			

func _on_body_entered(body):
	if body is Player:
		entered = true

func _on_body_exited(body):
	if body is Player:
		entered = false
