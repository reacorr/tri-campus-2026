extends CanvasLayer

const CHOICE_BUTTON_SCENE = preload("res://Scenes/choice_button.tscn")

@onready var text_label = $"Dialogue Label"
@onready var choice_container = $"Choice Container"

var current_dialogue_data = {}
var current_node_key = "start"

func _ready():
	hide() # Start hidden

# Function is called when the NPC and the player interacts
func start_conversation(data: Dictionary):
	current_dialogue_data = data
	current_node_key = "start"
	show()
	display_node()

func display_node():
	# Choice Buttons
	for child in choice_container.get_children():
		child.queue_free()
	
	# Get the current conversation
	var node = current_dialogue_data[current_node_key]
	text_label.text = node["text"]
	
	# Creating a button for each choice
	for choice_text in node["choices"]:
		var target_node = node["choices"][choice_text]
		create_choice_button(choice_text, target_node)

func create_choice_button(label_text, target):
	var btn = CHOICE_BUTTON_SCENE.instantiate()
	var btn_label = btn.get_node("ChoiceLabel")
	if btn_label:
		btn_label.text = label_text
	
	choice_container.add_child(btn)
	btn.pressed.connect(_on_choice_selected.bind(target))

func _on_choice_selected(target):
	if target == "reset":
		get_tree().paused = false
		hide()
	elif target == "end_game":
		finish_game()
	else:
		current_node_key = target
		display_node()

func finish_game():
	print("Game Over")
	hide()
	get_tree().change_scene_to_file("res://Scenes/final_scene.tscn")
