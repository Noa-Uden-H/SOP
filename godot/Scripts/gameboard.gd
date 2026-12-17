extends MarginContainer
class_name GameBoard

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

var move_count: int = 0

func _ready() -> void:
	_setup_fade()
	initialize_board()
	solved_state = board.duplicate_deep()
	#print(solved_state)
	#print(board)

#Flips the direction of the fade based on the color_fade_origin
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
	board.clear()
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
	# Calculate color, x controls green, y controls blue
	# Removes lightest color if flipped (x+_x_offset), and flips the direction (_x_offset + (a*_x_step)

	# If a direction is flipped, the calculation will work out to: 1+(x+1*-x_step)
	# Without flip: 0+(x+0*x_step) = x*x_step
	var green = _x_offset + ((x + _x_offset) * _x_step)
	var blue = _y_offset + ((y + _y_offset) * _y_step)
	return Color(1, green, blue)

## Input array should be: [horisontal: bool, index: int, amount: int]
func Move(move_array: Array = [false, 0, 0]) -> void:
	var horisontal: bool = move_array[0]
	var index: int = move_array[1]
	var amount: int = move_array[2]
	if index >= board_size:
		return
	
	if horisontal:
		var temp_row = _cycle_arr(board[index], amount)
		board[index] = temp_row.duplicate_deep()
	else:
		var temp_col: Array = []
		for row in board:
			temp_col.append(row[index])
			row.remove_at(index)
		temp_col = _cycle_arr(temp_col, amount)
		for i in range(board_size):
			board[i].insert(index,temp_col[i])
	update_board()
	move_count += abs(amount)
	await get_tree().process_frame


func _cycle_arr(arr: Array, amount: int) -> Array:
	var new_arr: Array = []
	for i in range(len(arr)):
		new_arr.append(arr[(i-amount)%board_size]) # arr at index i-amount is appended to new_arr 
	return new_arr


func update_board() -> void:
	var UI_rows = $GameBoardColumn.get_children()
	for row: HBoxContainer in UI_rows:
		for node: Tile in row.get_children():
			row.remove_child(node)
	
	for row_index in range(board_size):
		for i in board[row_index]:
			UI_rows[row_index].add_child(i)


func GenerateScramble(scramble_length: int) -> Array[Array]:
	var scramble: Array[Array] = []
	var horisontal: bool = true
	for i in range(scramble_length):
		for index in range(board_size):
			var move: Array = []
			var amount: int = randi_range(-board_size+1,board_size-1)
			move = [horisontal, index, amount]
			scramble.append(move)
		horisontal = not horisontal
	return scramble

func CheckSolved() -> bool:
	return true if board == solved_state else false
