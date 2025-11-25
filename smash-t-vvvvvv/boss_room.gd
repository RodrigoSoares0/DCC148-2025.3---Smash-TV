extends Node2D

func _ready():
	var boss = $Boss
	if boss:
		boss.boss_died.connect(victory)
		
	$CanvasLayer/VictoryScreen.visible = false

func victory():
	$CanvasLayer/VictoryScreen.visible = true
	
	get_tree().paused = true

func _on_button_pressed():
	get_tree().paused = false
	
	get_tree().change_scene_to_file("res://world.tscn")
