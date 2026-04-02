extends CharacterBody2D

const SPEED = 300
const JUMP_VELOCITY = -600
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var hp = 3
var attack_scene = preload("res://attack.tscn")
var facing = 1
var invincible = false

func _ready():
	add_to_group("player")

func _physics_process(delta):
	if not is_on_floor():
		velocity.y += gravity * delta
		
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		
	var direction = Input.get_axis("ui_left", "ui_right")
	velocity.x = direction * SPEED
	
	if direction != 0:
		facing = direction
		
	if Input.is_action_just_pressed("attack"):
		attack()
	
	move_and_slide()
		
func attack():
	# print("attack called!")
	var atk = attack_scene.instantiate()
	atk.position = position + Vector2(40 * facing, 0)
	get_parent().add_child(atk)

func take_damage():
	if invincible:
		return
	hp -= 1
	print("HP: ", hp)
	if hp <= 0:
		die()
		return
	invincible = true
	await get_tree().create_timer(1.0).timeout
	invincible = false
		
func die():
	get_parent().show_gameover()
	queue_free()
