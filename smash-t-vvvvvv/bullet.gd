extends Area2D

var direction = Vector2.ZERO
var speed = 600.0

func _physics_process(delta):
	position += direction * speed * delta 

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemies"):
		
		body.take_damage(1)
		
		queue_free()
