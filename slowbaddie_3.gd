extends Area2D

var health = 3
var tower
#basically the same as normal but slower but stronger

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	tower = get_parent().get_parent().get_node("tower3")

# Move the Baddie
func _process(delta: float) -> void:
	position.x = position.x + Globalvars.slowmovespeed
	$Health.text = str(health)
	if health <= 0:
		tower.score += 2
		queue_free()
#Check if baddie has been clicked on
func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	#use if event rather than if Input to avoid double counting mouse click
	if event.is_action_pressed("kill"):
		health -= 1
		
#check if baddie hit a Physics Body, except now it takes even more clicks.
func _on_body_entered(body: Node2D) -> void:
	body.health -= 3
	queue_free()
