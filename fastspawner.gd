extends Node2D

var fastbaddie = preload("res://fastbaddie_3.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_timer_timeout() -> void:
	var newfastbaddie = fastbaddie.instantiate()
	add_child(newfastbaddie)
	newfastbaddie.position.y = randi_range(250,1920)
