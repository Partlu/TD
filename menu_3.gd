extends CanvasLayer

var tower
var purchasedmovespeed = 0
var purchasedslowspawn = 0
var normalmovespeed
var slowmovespeed
var fastmovespeed
var spawnertimer
var slowspawnertimer
var fastspawnertimer
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	tower = get_parent().get_node("tower3")
	spawnertimer = get_parent().get_node("Spawner3/Timer")
	slowspawnertimer = get_parent().get_node("Slowspawner3/Timeforslowguys")
	fastspawnertimer = get_parent().get_node("Fastspawner3/Timer")
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("togglemenu"):
		visible = !visible
		get_tree().paused = !get_tree().paused

#Prices are not final
func _on_buyhealth_pressed() -> void:
	if tower.score >= 15:
		tower.health += 15
		tower.score -= 15

func _on_slowenemies_pressed() -> void:
	if tower.score >= 30 and purchasedmovespeed == 0:
		Globalvars.normalmovespeed -= 1.5
		Globalvars.slowmovespeed -= 1.5
		Globalvars.fastmovespeed -= 1.5
		tower.score -= 30
		purchasedmovespeed += 1
	if purchasedmovespeed == 1:
		$Panel/VBoxContainer/slowenemies.disabled = true

func _on_slowspawn_pressed() -> void:
	if tower.score >= 50 and purchasedslowspawn == 0:
		tower.score -= 50
		purchasedslowspawn += 1
		Globalvars.spawntimerpurchase = true
		spawnertimer.wait_time += 1.5
		slowspawnertimer.wait_time += 1.5
		fastspawnertimer.wait_time += 1.5
	if purchasedslowspawn == 1:
		$Panel/VBoxContainer/slowspawn.disabled = true


func _on_off_pressed() -> void:
	get_tree().quit()
