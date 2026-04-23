extends Control


func _on_start_button_pressed() -> void:
	print("Start Pressed")
	get_tree().change_scene_to_file("res://Scenes/test-level.tscn")
