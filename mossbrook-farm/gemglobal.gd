extends Node

var LBlue := false
var Blue := false
var Red := false
var Clear := false
var Pink := false
var Purple := false
var total := 0

func gemnamer(gemname, boolean) -> void:
	if gemname == "LBlue":
		LBlue = boolean
	elif gemname == "Blue":
		Blue = boolean
	elif gemname == "Red":
		Red = boolean
	elif gemname == "Clear":
		Clear = boolean
	elif gemname == "Pink":
		Pink = boolean
	elif gemname == "Purple":
		Purple = boolean
	else:
		push_error("gemname " + str(gemname) + " doesnt exist or " + str(boolean) + " is not valid")
		return
	print(str(gemname) + " sucessfully changed to " + str(boolean))

func findtotal() -> int:
	total = 0
	if LBlue:
		total += 1
	if Blue:
		total += 1
	if Red:
		total += 1
	if Clear:
		total += 1
	if Pink:
		total += 1
	if Purple:
		total += 1
	return total
