extends Control

func _ready():
	$CenterContainer/VBoxContainer/Button.pressed.connect(_on_play_pressed)
	
func _on_play_pressed():
	get_tree().change_scene_to_file("res://main.tscn")
