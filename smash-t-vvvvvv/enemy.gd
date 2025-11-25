extends CharacterBody2D

signal enemy_died 

@export var bomb_scene : PackedScene 
@export var drop_chance : float = 0.1 

var speed = 150.0
var health = 3

func _physics_process(_delta):
	var player = get_tree().get_first_node_in_group("player")
	if player:
		var direction = (player.global_position - global_position).normalized()
		velocity = direction * speed
		move_and_slide()
		
		for i in get_slide_collision_count():
			var collision = get_slide_collision(i)
			var collider = collision.get_collider()
			
			if collider.is_in_group("player"):
				collider.take_damage(1)

func take_damage(amount):
	health -= amount
	if health <= 0:
		die()

func die():
	enemy_died.emit()
	
	if randf() <= drop_chance:
		spawn_bomb()
	
	queue_free()

func spawn_bomb():
	if bomb_scene == null: return
	var bomb = bomb_scene.instantiate()
	bomb.global_position = global_position
	get_parent().add_child(bomb)
	
