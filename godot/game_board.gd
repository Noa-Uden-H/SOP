extends MarginContainer
@export var board_size: int
var board: Array[Array] = []
var solved_state: Array[Array]

@export var color_fade_origin: StringName = &"TL"
@export var color_fade_strength: float = 0.1

@onready var column = $GameBoardColumn

func _ready() -> void:
	initialize_board()
	solved_state = board.duplicate_deep()
	#print(solved_state)
	#print(board)


func initialize_board() -> void:
	color_fade_strength = clampf(color_fade_strength, 0.01, 1.0/(board_size))
	var numbers = range(1, board_size**2+1, 1)
	fill_board(numbers)


func fill_board(tile_order: Array) -> void:
	var index: int = 0
	for i in range(board_size):
		board.append([])
		
		var row = HBoxContainer.new()
		row.name = "GameBoardRow" + str(i)
		column.add_child(row)
		
		for j in range(board_size):
			var tile = Tile.new()
			tile.create(tile_order[index],_calculate_color(j,i))
			get_node("GameBoardColumn/GameBoardRow"+str(i)).add_child(tile)
			
			board[i].append(tile)
			index += 1


func _calculate_color(x: int, y: int) -> Color:
	x = x+1 if color_fade_origin.ends_with("R") else x
	y = y+1 if color_fade_origin.begins_with("B") else y
	
	match color_fade_origin:
		&"TL":
			return Color(1,(x*color_fade_strength),(y*color_fade_strength))
		&"TR":
			return Color(1,1-(x*color_fade_strength),(y*color_fade_strength))
		&"BL":
			return Color(1,(x*color_fade_strength),1-(y*color_fade_strength))
		&"BR":
			return Color(1,1-(x*color_fade_strength),1-(y*color_fade_strength))
	return Color()
