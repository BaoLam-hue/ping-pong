extends CanvasLayer

signal start_game

func _on_button_button_up():
	start_game.emit()
	$".".hide()
