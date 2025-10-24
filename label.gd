extends Label

signal end_game

@export var time_limit = 60
var time_left
func _ready() -> void:
	reset_timer()
	$".".set_text(str(time_left))

func update_time(time):
	$".".set_text(str(time))

func _on_timer_timeout(): 
	if (time_left > 0):
		time_left -= 1
		update_time(time_left)
	if time_left == 0:
		end_game.emit()
		$Timer.stop()

func reset_timer():
	time_left = time_limit
	$Timer.start()
