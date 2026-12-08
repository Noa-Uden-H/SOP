extends MarginContainer
@export var board_size: int
var board: Array[Array] = []
var solved_state: Array[Array]

@export var color_fade_origin: StringName = &"TL"
var color_fade_strength: float

var _x_offset: float = 0.0
var _y_offset: float = 0.0
var _x_step: float
var _y_step: float

@onready var column = $GameBoardColumn

func _ready() -> void:
	_setup_fade()
	initialize_board()
	solved_state = board.duplicate_deep()
	#print(solved_state)
	#print(board)


func _setup_fade() -> void:
	color_fade_strength = 1.0/board_size
	_x_step = color_fade_strength
	_y_step = color_fade_strength
	
	var _flip_x: bool = true if color_fade_origin.ends_with("R") else false
	var _flip_y: bool = true if color_fade_origin.begins_with("B") else false
	
	if _flip_x:
		_x_step = -color_fade_strength
		_x_offset = 1.0
	if _flip_y:
		_y_step = -color_fade_strength
		_y_offset = 1.0


func initialize_board() -> void:
	var numbers = range(1, board_size**2+1, 1)
	
	var index: int = 0
	for i in range(board_size):
		board.append([])
		
		var row = HBoxContainer.new()
		row.name = "GameBoardRow" + str(i)
		column.add_child(row)
		
		for j in range(board_size):
			var tile = Tile.new()
			tile.create(numbers[index], _calculate_color(j,i))
			row.add_child(tile) # Add tile as child of HBox with index 'i'
			
			board[i].append(tile)
			index += 1

func _calculate_color(x: int, y: int) -> Color:
	var green = _x_offset + ((x + _x_offset) * _x_step)
	var blue = _y_offset + ((y + _y_offset) * _y_step)
	# green = _x_start + ((x + _x_offset) * _x_step)
	
	# Removes lightest color based on direcion
	#x = x+1 if _flip_x else x
	#y = y+1 if _flip_y else y
	
	# Calculate color, x controls green, y controls blue
	#var green = x*color_fade_strength
	#var blue = y*color_fade_strength
	
	# Flip fade direction
	#green = (1-0 - green) if _flip_x else green
	#blue = (1-0 - blue) if _flip_y else blue
	
	return Color(1, green, blue)


func move_row(row_index: int, direction: int) -> void:
	var row: HBoxContainer = column.get_child(row_index)
	var tiles_in_row: Array[Node] = row.get_children()
	
	var tile_index = 0 if direction == -1 else -1
	direction = -1 if direction == -1 else 0
	#Either move last child to the front or the first child to the back, effectively shifting the row
	row.move_child(tiles_in_row[tile_index],direction)
	
	board[row_index] = row.get_children() # Set row in board to reflect updated board

func move_col(col_index: int, direction: int) -> void:
	var tiles: Array[Tile]
	for row: HBoxContainer in column.get_children():
		var tile = row.get_child(col_index)
		tiles.append(tile)
		row.remove_child(tile)
	
	var moved_tiles: Array[Tile]
	if direction == 1:
		moved_tiles = tiles.slice(0,-1)
		moved_tiles.push_front(tiles[-1])
	elif direction == -1:
		moved_tiles = tiles.slice(1)
		moved_tiles.push_back(tiles[0])
	else:
		moved_tiles = tiles
	
	var rows: Array[Node] = column.get_children()
	for i in board_size:
		var tile = moved_tiles[i]
		rows[i].add_child(moved_tiles[i])
		rows[i].move_child(moved_tiles[i], col_index)
		board[i][col_index] = moved_tiles[i]
