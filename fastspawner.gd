extends Node2D

var fastbaddie = preload("res://fastbaddie.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timer_timeout() -> void:
	var newfastbaddie = fastbaddie.instantiate()
	add_child(newfastbaddie)
	newfastbaddie.position.y = randi_range(0,1920)
