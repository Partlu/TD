extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

#upon pressing the button, it goes back to level 1
func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://level_3.tscn")
	if Globalvars.normalmovespeed > 5:
		Globalvars.normalmovespeed == 5
	if Globalvars.slowmovespeed > 3.5:
		Globalvars.slowmovespeed = 3.5
	if Globalvars.fastmovespeed > 7.5:
		Globalvars.fastmovespeed = 7.5

func _on_button_2_pressed() -> void:
	get_tree().change_scene_to_file("res://main_menu.tscn")
	if Globalvars.normalmovespeed > 5:
		Globalvars.normalmovespeed == 5
	if Globalvars.slowmovespeed > 3.5:
		Globalvars.slowmovespeed = 3.5
	if Globalvars.fastmovespeed > 7.5:
		Globalvars.fastmovespeed = 7.5

func _on_button_3_pressed() -> void:
	get_tree().quit()
