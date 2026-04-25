extends Control

var sounds : Array[Node]

func _ready() -> void:
	sounds = get_tree().get_nodes_in_group("sound")
	for i in sounds:
		if i.name == "Music":
			i.play()

func _on_start_button_pressed() -> void:
	print("Start Pressed")
	get_tree().change_scene_to_file("res://Scenes/level1.tscn")
