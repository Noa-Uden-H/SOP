extends Control
var board: Array[Array] = []
var board_size: int
var solved_state: Array[Array]

@onready var column = $GameBoardColumn

func _ready() -> void:
	initialize_board(7)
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
		
		var row = HBoxContainer.new()
		row.name = "GameBoardRow" + str(i)
		column.add_child(row)
		
		for j in range(board_size):
			var tile = Tile.new()
			tile.create(tile_order[index],Color(1,(j*0.1),(i*0.1),1))
			get_node("GameBoardColumn/GameBoardRow"+str(i)).add_child(tile)
			
			board[i].append(tile)
			index += 1
