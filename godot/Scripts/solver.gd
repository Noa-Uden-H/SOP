extends MarginContainer
class_name Solver

var lowest_solved_rows: int = -1

var board: GameBoard
var solution: Array[Array]

var current_tile_y: int = -1
var current_tile_x: int = -1
var current_target_y: int = 0
var current_target_x: int = 0

# For last row
var first_tile_y: int = 0
var first_tile_x: int = 0
var solved_last_row: int = 0
var buffer: int = 0

var neutral_move: Array = [false, 0, 0]
var undo_setup_move: Array = neutral_move

func Initialize(gameboard: Node) -> void:
	board = gameboard
	solution = gameboard.solved_state

func _Scramble() -> void:
	var scramble_moves: Array[Array] = board.GenerateScramble(5)
	await Execute_Moves(scramble_moves)

func _Solve() -> void:
	board.move_count = 0
	if board.board == solution:
		return
	for i in range(1,board.board_size**2):
		var next_target = _find_tile(i, solution)
		current_target_y = next_target[0]
		current_target_x = next_target[1]
		if i == board.board_size**2-board.board_size:
			await _last_row(i+1)
			return
		
		await _insert_tile(i)
		if i % board.board_size == 0:
			lowest_solved_rows += 1

func Generate_Moves() -> void:
	pass

func Execute_Moves(moves: Array[Array]) -> void:
	for move in moves:
		await board.Move(move)
	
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

func _last_row(first_tile_number: int) -> void:
	buffer = _update_buffer()
	first_tile_y = board.board_size-1
	if buffer != first_tile_number:
		first_tile_x = _find_tile(first_tile_number, board.board)[1]
		await _move_bottom_row(-first_tile_x)
	
	for i in range(first_tile_number, board.board_size**2):
		if i == int(str(board.board[first_tile_y][(i%board.board_size)-1])):
			solved_last_row += 1
			continue
		await _last_row_insert(i)
		buffer = _update_buffer()
		solved_last_row += 1
	
	buffer = _update_buffer()
	var last_slot: int = board.board[board.board_size-1][board.board_size-1].tile_number
	
	current_target_y = 0
	current_target_x = 0
	lowest_solved_rows = -1
	solved_last_row = 0
	
	_solved()
	
	# If board is not solved after first pass of _last_row()
	if (board.board_size % 2 != 0):
		await _last_row(first_tile_number)
	
	for i in range(board.board_size):
		_move_bottom_row(1)
		if _solved():
			return
	
	# Resolve odd parity
	if abs(last_slot - buffer) == board.board_size:
		_odd_parity(first_tile_number)
	else:
		await _move_bottom_row(1)
		_odd_parity(first_tile_number)
		if !board.CheckSolved():
			await _move_bottom_row(1)
			_odd_parity(first_tile_number)

func _last_row_insert(number: int) -> void:
	var tile_index: int = _find_tile(number, board.board)[1]
	if (tile_index == board.board_size-1) and (buffer != number):
		await _move_bottom_row(1)
		await board.Move([false, board.board_size-1, 1])
		await _move_bottom_row(-1)
		await board.Move([false, board.board_size-1, -1])
	if (buffer != number):# and (tile_index != board.board_size-1):
		await board.Move([false, board.board_size-1, 1])
		await _move_bottom_row(board.board_size-tile_index-1)
		await board.Move([false, board.board_size-1, -1])
		await _move_bottom_row(tile_index-board.board_size+1)
	await _move_bottom_row(board.board_size-(solved_last_row+1))
	await board.Move([false, board.board_size-1, 1])
	await _move_bottom_row((solved_last_row+1)-board.board_size)
	await board.Move([false, board.board_size-1, -1])

func _update_buffer() -> int:
	return int(str(_get_buffer()))

func _move_bottom_row(amount: int) -> void:
	await board.Move([true, first_tile_y, amount])
	first_tile_x = (first_tile_x + amount) % board.board_size

func _get_buffer() -> Tile:
	return board.board[board.board_size-2][board.board_size-1]

func _odd_parity(first_tile_number: int):
	var buffer: int = _update_buffer()
	var loop_amount: int = board.board_size
	if buffer != first_tile_number:
		loop_amount -= 1
	for n in range(loop_amount):
		await board.Move([false,board.board_size-1,1])
		await _move_bottom_row(1)
		await board.Move([false,board.board_size-1,-1])
		await _move_bottom_row(1)
	for i in range(board.board_size):
		await _move_bottom_row(1)
		if board.CheckSolved():
				return
	for i in range(board.board_size):
		if _check_tile_number(board.board[board.board_size-1][board.board_size-2], board.board_size**2):
			await _move_bottom_row(1)
			await board.Move([false,board.board_size-1,1])
			await _move_bottom_row(-1)
			await board.Move([false,board.board_size-1,-1])
			if board.CheckSolved():
				return
	await _move_bottom_row(1)
	var first_tile_index: int = _find_tile(first_tile_number, board.board)[1]
	await _move_bottom_row(-first_tile_index)

func _solved() -> bool:
	if board.CheckSolved():
		$VBoxContainer/MoveCount.text = str(board.move_count)
		$VBoxContainer/MoveCount.show()
		board.move_count = 0
		return true
	return false
