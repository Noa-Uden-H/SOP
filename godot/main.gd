extends Control


func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_row_2_1_pressed() -> void:
	$GridContainer/GameBoard.move_row(2,1)


func _on_row_2_n_1_pressed() -> void:
	$GridContainer/GameBoard.move_row(2,-1)


func _on_col_2_1_pressed() -> void:
	$GridContainer/GameBoard.move_col(2, 1)


func _on_col_2_n_1_pressed() -> void:
	$GridContainer/GameBoard.move_col(2, -1)
