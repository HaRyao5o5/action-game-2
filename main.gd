extends Node2D

func _process(delta):
	update_hp_label()
	
func update_hp_label():
	var player = get_node_or_null("Player")
	if player:
		$CanvasLayer/HPLabel.text = "HP: " + "❤".repeat(player.hp)

func show_gameover():
	var gameover = load("res://gameover.tscn").instantiate()
	get_tree().root.add_child(gameover)
	$CanvasLayer/HPLabel.visible = false
