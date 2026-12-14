extends MarginContainer
class_name Solver

var lowest_solved_rows: int = -1

var board: GameBoard
var solution: Array[Array]

var current_tile_y: int = -1
var current_tile_x: int = -1
var current_target_y: int = 0
var current_target_x: int = 0

func Initialize(gameboard: Node) -> void:
	board = gameboard
	solution = gameboard.solved_state
	await $VBoxContainer/SolveFromMoves.pressed
	Test_Solve()

func Solve() -> void:
	pass

func Test_Solve() -> void:
	for i in range(1, board.board_size+1):
		_insert_tile(i)
		current_target_x += 1
	
func Generate_Moves() -> void:
	pass

func Execute_Moves() -> void:
	pass
	
func _insert_tile(number: int) -> void:
	var current_tile_pos = _find_tile(number)
	if current_tile_pos == []:
		return
	current_tile_y = current_tile_pos[0]
	current_tile_x = current_tile_pos[1]
	
	if board.board[current_target_y][current_target_x] == solution[current_target_y][current_target_x]:
		print(str(number) + " is already solved")
		return
	
	_setup_tile()
	
	var distance_x: int = current_target_x - current_tile_x
	var distance_y: int = current_target_y - current_tile_y
	# Indsæt med kommutator
	board.Move(false, current_target_x, -distance_y)
	board.Move(true, current_tile_y, distance_x)
	board.Move(false, current_target_x, distance_y)
	board.Move(true, current_tile_y, -distance_x)
	
func _setup_tile() -> void:
	if current_tile_y <= lowest_solved_rows:
		var distance_down: int = lowest_solved_rows+1 - current_tile_y
		board.Move(false, current_tile_x, distance_down)
		current_tile_y += distance_down
	if current_tile_x == current_target_x:
		board.Move(true, current_tile_y, 1)
		current_tile_x += 1

func _find_tile(number: int) -> Array[int]:
	for i in range(board.board_size):
		if i > lowest_solved_rows:
			var index: int = board.board[i].find_custom(_check_tile_number.bind(number))
			if index != -1:
				return [i,index]
	return []

func _check_tile_number(tile: Tile, number: int) -> bool:
	return tile != null and tile.tile_number == number


func _last_row() -> void:
	pass


func _on_solve_pressed() -> void:
	board.update_board()
	print("Solve Pressed")
