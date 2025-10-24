extends Node2D

var p1_score : int = 0
var p2_score : int = 0

func _ready():
	$PlayerWhoWin.hide()
	$TimeLimit/Timer.start()

func reset_player_pos():
	$"Player 1".position = Vector2(40,250)
	$"Player 2".position = Vector2(940,250)

func reset_ball_pos():
	$Ball._ready()

func _process(_delta):
	if $Ball.has_signal("out_of_bounds") and $Ball.position.x > $".".get_viewport_rect().size.x:
		p1_score += 1
		$P1ScoreLabel.text = str(p1_score)
		reset_ball_pos()
	if $Ball.has_signal("out_of_bounds") and $Ball.position.x < 0:
		p2_score += 1
		$P2ScoreLabel.text = str(p2_score)
		reset_ball_pos()

func _on_time_limit_end_game():
	get_tree().paused = true
	if p1_score > p2_score:
		$PlayerWhoWin/WhoWinLabel.set_text("PLAYER 1 WIN!")
	if p1_score < p2_score:
		$PlayerWhoWin/WhoWinLabel.set_text("PLAYER 2 WIN!")
	if p1_score == p2_score:
		$PlayerWhoWin/WhoWinLabel.set_text("NO ONE WIN...")
	$PlayerWhoWin.show()

func _on_player_who_win_start_game():
	get_tree().paused = false
	p1_score = 0
	p2_score = 0
	$P1ScoreLabel.set_text("0")
	$P2ScoreLabel.set_text("0")
	$TimeLimit._ready()
	reset_ball_pos()
	reset_player_pos()
