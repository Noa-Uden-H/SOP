extends MarginContainer
class_name Solver

var lowest_solved_rows: int = -1

var board: GameBoard
var solution: Array[Array]

var current_tile_y: int = -1
var current_tile_x: int = -1
var current_target_y: int = 0
var current_target_x: int = 0

var neutral_move: Array = [false, 0, 0]
var undo_setup_move: Array = neutral_move

func Initialize(gameboard: Node) -> void:
	board = gameboard
	solution = gameboard.solved_state

func _Solve() -> void:
	if board.board != solution:
		for i in range(1,board.board_size**2):
			var next_target = _find_tile(i, solution)
			current_target_y = next_target[0]
			current_target_x = next_target[1]
			if i == board.board_size**2-board.board_size:
				_last_row()
				return
			
			await _insert_tile(i)
			if i % board.board_size == 0:
				lowest_solved_rows += 1

func Generate_Moves() -> void:
	pass

func Execute_Moves() -> void:
	pass
	
func _insert_tile(number: int) -> void:
	var current_tile_pos = _find_tile(number, board.board)
	if current_tile_pos == []:
		return
	current_tile_y = current_tile_pos[0]
	current_tile_x = current_tile_pos[1]
	
	if _check_current_tile_solved():
		return
	
	await _setup_tile()
	
	var distance_x: int = current_target_x - current_tile_x
	var distance_y: int = current_target_y - current_tile_y
	# Indsæt med kommutator
	await board.Move([false, current_target_x, -distance_y])
	await board.Move([true, current_tile_y, distance_x])
	await board.Move([false, current_target_x, distance_y])
	await board.Move(undo_setup_move)
	undo_setup_move = neutral_move
	
func _setup_tile() -> void:
	if current_tile_y <= lowest_solved_rows + 1:
		var distance_down: int = lowest_solved_rows + 2 - current_tile_y # Tile gets moved to the row below the current working row
		await board.Move([false, current_tile_x, distance_down])
		current_tile_y += distance_down
		undo_setup_move = [false, current_tile_x, -distance_down]
	if current_tile_x == current_target_x:
		await board.Move([true, current_tile_y, 1])
		current_tile_x = (current_tile_x + 1) % board.board_size

func _find_tile(number: int, search_board: Array[Array]) -> Array[int]: ## Returns [y,x] coordinates for tile with tile.number == number in search_board
	for i in range(board.board_size):
		if i > lowest_solved_rows:
			var index: int = search_board[i].find_custom(_check_tile_number.bind(number))
			if index != -1:
				return [i,index]
	return []

func _check_tile_number(tile: Tile, number: int) -> bool:
	return tile != null and tile.tile_number == number

func _check_current_tile_solved() -> bool:
	return true if board.board[current_target_y][current_target_x] == solution[current_target_y][current_target_x] else false

func _last_row() -> void:
	current_target_y = 0
	current_target_x = 0
	lowest_solved_rows = -1
