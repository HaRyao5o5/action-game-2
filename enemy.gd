extends CharacterBody2D

const SPEED = 100
var direction = 1
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var shoot_timer = 0.0
const SHOOT_INTERVAL = 2.0
var bullet_scene = preload("res://enemy_bullet.tscn")
var player = null
var hp = 1

func _ready():
	add_to_group("enemy")

func _physics_process(delta):
	if not is_on_floor():
		velocity.y += gravity * delta
		
	velocity.x = SPEED * direction
	
	move_and_slide()
	
	if is_on_wall():
		direction *= -1
		
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		if collision.get_collider().is_in_group("player"):
			collision.get_collider().take_damage()
			
	shoot_timer += delta
	if shoot_timer >= SHOOT_INTERVAL:
		shoot_timer = 0.0
		shoot()
		
func shoot():
	player = get_tree().get_first_node_in_group("player")
	if player == null:
		return
	var bullet = bullet_scene.instantiate()
	bullet.position = position
	var dir = (player.position - position).normalized()
	bullet.velocity = dir * 300
	get_parent().add_child(bullet)
	
func take_damage():
	hp -= 1
	if hp <= 0:
		die()
			
func die():
	queue_free()
