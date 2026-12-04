extends Node2D

var baddie = preload("res://normalbaddie.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	print($Timer.wait_time)
	if Globalvars.spawntimerpurchase == true:
		$Timer.wait_time += 1.5

func _on_timer_timeout() -> void:
	var newbaddie = baddie.instantiate()
	add_child(newbaddie)
	newbaddie.position.y = randi_range(0,1920)
