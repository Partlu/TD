extends StaticBody2D

var health = 50
var score = 0
var scorereq = 100
var finalreached = false
var spawnertimer
var slowspawnertimer
var fastspawnertimer
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Globalvars.normalmovespeed > 5:
		Globalvars.normalmovespeed == 5
	if Globalvars.slowmovespeed > 3.5:
		Globalvars.slowmovespeed = 3.5
	if Globalvars.fastmovespeed > 7.5:
		Globalvars.fastmovespeed = 7.5
	spawnertimer = get_parent().get_node("Spawner3/Timer")
	slowspawnertimer = get_parent().get_node("Slowspawner3/Timeforslowguys")
	fastspawnertimer = get_parent().get_node("Fastspawner3/Timer")
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	%statsbar3/healthstats.text = "Health: " +str(health)
	%statsbar3/score.text = "Score: " +str(score)
	%statsbar3/scorereq.text = "Score required: " +str(scorereq)
	if health <= 0:
		get_tree().change_scene_to_file("res://gameover_3.tscn")
	if score >= scorereq and finalreached == false:
		score == 0
		spawnertimer.wait_time -= 1
		slowspawnertimer.wait_time -= 1
		fastspawnertimer.wait_time -= 1
		finalreached = true
