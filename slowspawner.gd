extends Node2D

var slowbaddie = preload("res://slowbaddie.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Globalvars.spawntimerpurchase == true:
		$Timeforslowguys.wait_time += 1.5

func _on_timeforslowguys_timeout() -> void:
	var newslowbaddie = slowbaddie.instantiate()
	add_child(newslowbaddie)
	newslowbaddie.position.y = randi_range(0,1920)
