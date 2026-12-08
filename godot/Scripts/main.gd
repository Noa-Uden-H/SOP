extends Control


func _ready() -> void:
	for slot: Control in $GridContainer.get_children():
		if "Controls" in slot.name:
			for i in range($GridContainer/GameBoard.board_size):
				var button = Button.new()
				
				var orientation = &"horisontal" if slot is VBoxContainer else &"vertical"
				var direction = 1 if (slot.name.contains("Right") or slot.name.contains("Bottom")) else -1
				button.text = "+" if direction == 1 else "-"
				button.custom_minimum_size = Vector2(50,50)
				
				button.pressed.connect(control_press.bind(i, orientation, direction))
				slot.add_child(button)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func control_press(index: int, orientation: StringName, direction: int) -> void:
	match orientation:
		&"horisontal":
			$GridContainer/GameBoard.move_row(index, direction)
		&"vertical":
			$GridContainer/GameBoard.move_col(index, direction)


func _on_row_2_1_pressed() -> void:
	$GridContainer/GameBoard.move_row(2,1)


func _on_row_2_n_1_pressed() -> void:
	$GridContainer/GameBoard.move_row(2,-1)


func _on_col_2_1_pressed() -> void:
	$GridContainer/GameBoard.move_col(2, 1)


func _on_col_2_n_1_pressed() -> void:
	$GridContainer/GameBoard.move_col(2, -1)
