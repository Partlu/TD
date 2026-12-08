extends StaticBody2D

var health = 50
var score = 0
var scorereq = 80

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	%statsbar/healthstats.text = "Health: " +str(health)
	%statsbar/score.text = "Score: " +str(score)
	%statsbar/scorereq.text = "Score required: " +str(scorereq)
	if health <= 0:
		get_tree().change_scene_to_file("res://gameover.tscn")
	if score >= scorereq:
	#placeholder for level 2
		get_tree().change_scene_to_file("res://win.tscn")
