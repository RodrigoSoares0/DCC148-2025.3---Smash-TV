extends CharacterBody2D

@export var speed: float = 300.0
@export var bullet_scene : PackedScene 
@onready var shoot_timer = $ShootTimer
@onready var invincibility_timer = $InvincibilityTimer
@onready var health_bar = $CanvasLayer/HealthBar
var health = 3
var is_dead = false

func _physics_process(delta):

	var move_direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")

	velocity = move_direction * speed

	move_and_slide()
		
	var shoot_direction = Input.get_vector("shoot_left", "shoot_right", "shoot_up", "shoot_down")

	if shoot_direction != Vector2.ZERO and shoot_timer.is_stopped():
		shoot(shoot_direction)
		shoot_timer.start()
		

func shoot(direction):
	
	if bullet_scene == null: 
		return

	var b = bullet_scene.instantiate()

	b.direction = direction.normalized() 

	b.global_position = global_position

	get_parent().add_child(b)

func take_damage(amount):
	if is_dead:
		return
		
	if !invincibility_timer.is_stopped():
		return
		
	health -= amount
	print("Vida do jogador: ", health)
	health_bar.value = health
	
	invincibility_timer.start()
	
	modulate = Color.RED
	await get_tree().create_timer(0.1).timeout
	modulate = Color.WHITE 
	
	if health <= 0:
		die()

func die():
	if is_dead: return 
	
	is_dead = true
	call_deferred("change_scene_game_over") 

func change_scene_game_over():
	get_tree().change_scene_to_file("res://game_over.tscn")
	
func _ready():
	health_bar.max_value = health
	health_bar.value = health
