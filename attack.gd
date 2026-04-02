extends Area2D

func _ready():
	body_entered.connect(_on_body_entered)
	# print("attack spawned at: ", position)
	await get_tree().create_timer(0.2).timeout
	queue_free()
	
func _on_body_entered(body):
	# print("hit: ", body.name)
	if body.is_in_group("enemy"):
		body.take_damage()
