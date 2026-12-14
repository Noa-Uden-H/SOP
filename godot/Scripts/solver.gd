extends MarginContainer
class_name Solver

var lowest_solved_rows: int = -1

var board: Node
var solution: Array[Array]

var current_tile_pos: Array[int] = [-1,-1]
var current_target_pos: Array[int] = [-1,-1]

func Initialize(gameboard: Node) -> void:
	board = gameboard
	solution = gameboard.solved_state
	await $VBoxContainer/SolveFromMoves.pressed
	print(_find_tile(3))

func Solve() -> void:
	pass
	
func GenerateMoves() -> void:
	pass

func ExecuteMoves() -> void:
	pass
	
func _insert_tile() -> void:
	pass
	
func _setup_tile() -> void:
	pass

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
