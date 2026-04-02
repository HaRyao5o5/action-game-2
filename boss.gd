extends CharacterBody2D

const SPEED = 80
const RUSH_SPEED = 500
var direction = 1
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var hp = 10
var phase = "patrol"
var action_timer = 0.0
const ACTION_INTERVAL = 3.0
var bullet_scene = preload("res://enemy_bullet.tscn")
var player = null

func _ready():
	add_to_group("enemy")
	
func _physics_process(delta):
	player = get_tree().get_first_node_in_group("player")
	
	if not is_on_floor():
		velocity.y += gravity * delta
		
	action_timer += delta
	if action_timer >= ACTION_INTERVAL:
		action_timer = 0.0
		choose_action()
		
	match phase:
		"patrol":
			velocity.x = SPEED * direction
			if is_on_wall():
				direction *= -1
		"rush":
			if player:
				var dir = sign(player.position.x - position.x)
				velocity.x = RUSH_SPEED * dir
		"shoot":
			velocity.x = 0
			shoot_spread()
			phase = "patrol"
		"jump":
			if is_on_floor():
				velocity.y = -800
			phase = "patrol"
	
	move_and_slide()
	
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		if collision.get_collider().is_in_group("player"):
			collision.get_collider().take_damage()
			
func choose_action():
	var actions = ["rush", "shoot", "jump"]
	phase = actions[randi() % actions.size()]
	
func shoot_spread():
	if player == null:
		return
	for i in range(8):
		var bullet = bullet_scene.instantiate()
		bullet.position = position
		var angle = deg_to_rad(i * 45)
		bullet.velocity = Vector2(cos(angle), sin(angle)) * 250
		get_parent().add_child(bullet)
		
func take_damage():
	hp -= 1
	print("Boss HP: ", hp)
	if hp <= 0:
		die()
		
func die():
	queue_free()
