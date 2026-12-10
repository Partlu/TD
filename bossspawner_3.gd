extends Node2D

var boss = preload("res://sawboss_1.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timer_timeout() -> void:
	var newboss = boss.instantiate()
	add_child(newboss)
	newboss.position.y = randi_range(0,1920)
