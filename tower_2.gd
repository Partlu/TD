extends StaticBody2D

var health = 50
var score = 0
var scorereq = 90

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
		Globalvars.normalmovespeed = 5
		Globalvars.slowmovespeed = 3.5
		Globalvars.fastmovespeed = 7.5

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	%statsbar/healthstats.text = "Health: " +str(health)
	%statsbar/score.text = "Score: " +str(score)
	%statsbar/scorereq.text = "Score required: " +str(scorereq)
	if health <= 0:
		get_tree().change_scene_to_file("res://gameover_2.tscn")
	if score >= scorereq:
		get_tree().change_scene_to_file("res://level_3.tscn")
