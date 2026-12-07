extends Control


func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button1_pressed() -> void:
	$"GridContainer/GameBoard".move_row(2,1)


func _on_button_2_pressed() -> void:
	$"GridContainer/GameBoard".move_row(2,-1)
