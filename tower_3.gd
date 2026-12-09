extends StaticBody2D

var health = 50
var score = 0
var scorereq = 140

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Globalvars.normalmovespeed > 5:
		Globalvars.normalmovespeed == 5
	if Globalvars.slowmovespeed > 3.5:
		Globalvars.slowmovespeed = 3.5
	if Globalvars.fastmovespeed > 7.5:
		Globalvars.fastmovespeed = 7.5

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	%statsbar3/healthstats.text = "Health: " +str(health)
	%statsbar3/score.text = "Score: " +str(score)
	%statsbar3/scorereq.text = "Score required: " +str(scorereq)
	if health <= 0:
		get_tree().change_scene_to_file("res://gameover.tscn")
	if score >= scorereq:
		get_tree().change_scene_to_file("res://win.tscn")
