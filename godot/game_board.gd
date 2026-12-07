extends Control
var board: Array = []
var board_size: int
var solved_state: Array

func _ready() -> void:
	initialize_board(10)
	solved_state = board.duplicate_deep()
	#print(solved_state)
	#print(board)


func initialize_board(side_length: int) -> void:
	board_size = side_length
	var numbers = range(1, board_size**2+1, 1)
	fill_board(numbers)


func fill_board(tile_order: Array) -> void:
	var index: int = 0
	for i in range(board_size):
		board.append([])
		for j in range(board_size):
			board[i].append(tile_order[index])
			index += 1
