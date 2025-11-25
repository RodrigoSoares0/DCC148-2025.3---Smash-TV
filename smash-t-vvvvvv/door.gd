extends Area2D

@export var next_room : PackedScene

var is_open = false

func _ready():
	$Sprite2D.modulate = Color.RED

func unlock():
	is_open = true
	$Sprite2D.modulate = Color.GREEN 

func _on_body_entered(body):
	if body.is_in_group("player") and is_open:
		if next_room:
			get_tree().change_scene_to_packed(next_room)
