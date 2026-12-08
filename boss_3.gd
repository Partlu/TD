extends Area2D

var health = 100
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if position.y > 100:
		position.y = position.y + 0.9
	$Health.text = str(health)
	if health <= 0:
		get_tree().change_scene_to_file("res://win.tscn")
		queue_free()

func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event.is_action_pressed("kill"):
		health -= 1
