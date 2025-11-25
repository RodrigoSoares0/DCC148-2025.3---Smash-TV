extends Node2D

@export var enemy_scene: PackedScene

var enemies_remaining_to_spawn = 10 
var enemies_alive = 0 

func _ready():
	var timer = get_node("Timer")
	timer.timeout.connect(spawn_enemy)

func spawn_enemy():
	if enemies_remaining_to_spawn <= 0:
		return

	if enemy_scene == null: return

	var spawns = []
	for child in get_children():
		if child is Marker2D:
			spawns.append(child)
	
	if spawns.is_empty(): return
	
	var random_point = spawns.pick_random()
	var enemy = enemy_scene.instantiate()
	enemy.global_position = random_point.global_position
	
	enemy.enemy_died.connect(_on_enemy_death)
	
	get_parent().add_child(enemy)
	
	enemies_remaining_to_spawn -= 1
	enemies_alive += 1

func _on_enemy_death():
	enemies_alive -= 1
	
	if enemies_remaining_to_spawn <= 0 and enemies_alive <= 0:
		win_room()

func win_room():
	get_tree().call_group("doors", "unlock")
