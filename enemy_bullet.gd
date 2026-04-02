extends Area2D

var velocity = Vector2.ZERO

func _ready():
	body_entered.connect(_on_body_entered)
	
func _physics_process(delta):
	position += velocity * delta
	if position.x < -100 or position.x > 1300:
		queue_free()
	
func _on_body_entered(body):
	if body.is_in_group("player"):
		body.take_damage()
		queue_free()
