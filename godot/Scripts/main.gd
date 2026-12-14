extends MarginContainer

func _ready() -> void:
	var solver_scene: PackedScene = load("res://Scenes/solver.tscn")
	var solver: Node = solver_scene.instantiate()
	solver.Initialize(%GameBoard)
	$HBoxContainer.add_child(solver)
	
	for slot: Control in %GameGrid.get_children():
		if "Controls" in slot.name:
			for i in range(%GameBoard.board_size):
				var button = Button.new()
				
				var horisontal = true if slot is VBoxContainer else false
				var direction = 1 if (slot.name.contains("Right") or slot.name.contains("Bottom")) else -1
				button.text = "+" if direction == 1 else "-"
				button.custom_minimum_size = Vector2(50,50)
				
				button.pressed.connect(control_press.bind(i, horisontal, direction))
				slot.add_child(button)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func control_press(index: int, horisontal: bool, direction: int) -> void:
	%GameBoard.Move([horisontal, index, direction])
	%GameBoard.update_board()
