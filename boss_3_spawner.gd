extends Node2D

var boss = preload("res://boss_3.tscn")
var tower
var spawned = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	tower = get_parent().get_node("tower3")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if tower.score >= 100 and spawned == false:
		var newboss = boss.instantiate()
		add_child(newboss)
		newboss.position.x = 200
		newboss.position.y = 800
		spawned = true
