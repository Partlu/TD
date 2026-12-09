extends Area2D

var health = 1
var tower
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	tower = get_parent().get_parent().get_parent().get_node("tower3")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.x = position.x + 4
	if health <= 0:
		queue_free()

func _on_body_entered(body: Node2D) -> void:
	body.health -= 3
	queue_free()

func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event.is_action_pressed("kill"):
		health -= 1
