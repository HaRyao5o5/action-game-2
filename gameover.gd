extends Control

func _ready():
	$CenterContainer/VBoxContainer/Button.pressed.connect(_on_retry_pressed)
	
func _on_retry_pressed():
	queue_free()
	get_tree().change_scene_to_file("res://title.tscn")
