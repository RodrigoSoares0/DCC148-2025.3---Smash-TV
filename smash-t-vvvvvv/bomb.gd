extends Area2D

func _on_body_entered(body):
	if body.is_in_group("player"):
		explode_everything()
		queue_free()

func explode_everything():
	var all_enemies = get_tree().get_nodes_in_group("enemies")
	
	for enemy in all_enemies:
		if enemy.has_method("die"):
			enemy.die()
