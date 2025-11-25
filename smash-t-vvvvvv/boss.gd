extends CharacterBody2D

signal boss_died 

var speed = 165.0 
var health = 20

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
	modulate = Color.RED
	await get_tree().create_timer(0.1).timeout
	modulate = Color.PURPLE 
	
	if health <= 0:
		die()

func die():
	boss_died.emit() 
	queue_free()
