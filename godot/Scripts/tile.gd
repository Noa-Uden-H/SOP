extends CenterContainer
class_name Tile

var tile_number: int


func create(number: int, color: Color) -> void:
	name = str(number)
	tile_number = number
	
	var background = ColorRect.new()
	background.color = color
	background.custom_minimum_size = Vector2(50,50)
	add_child(background)
	
	var label = Label.new()
	label.text = str(tile_number)
	add_child(label)
	label.show()


func _get(property: StringName) -> Variant:
	return property

func _to_string() -> String:
	return str(tile_number)
