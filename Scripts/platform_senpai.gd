extends CharacterBody2D

@onready var interact_label = $"Interact Label"
@onready var interaction_zone = $"Character Detection Zone"

var sounds : Array[Node]

var romance_dialogue = {
	"start": {
		"text": "H-Hi there... I'm platform-senpai...~",
		"choices": {
			"Hello there pwincess...": "pass",
			"Ew what": "fail"
		}
	},
	
	"pass": {
		"text": "Oh hehehe... you look so handsome...",
		"choices": {
			"Why thanks pwincess.~": "win",
			"I don't know where these clothes came from": "fail"
		}
	},
	
	"fail": {
		"text": "Oh... I see. Maybe we should talk later...",
		"choices": {
			"[End Conversation]": "reset"
		}
	},
	
	"win": {
		"text": "You've made me the happiest s-senpai!~ Take this gear...",
		"choices": {
			"Many Thanks! *Take Item*": "end_game"
		}
	}
}

func _input(event):
	if event.is_action_pressed("interact"):
		for i in sounds:
			if i.name == "Audio2":
				i.play()
		if interact_label.visible:
			DialogueManager.start_conversation(romance_dialogue)
			interact_label.hide()
		else:
			print("Could not find the UI Node")

func _ready():
	$AnimatedSprite2D.play("idle")
	# Connecting Signals
	#interaction_zone.body_entered.connect(_on_character_detection_zone_body_entered)
	#interaction_zone.body_exited.connect(_on_character_detection_zone_body_exited)
	interact_label.hide()
	
	sounds = get_tree().get_nodes_in_group("sound")
	for i in sounds:
		if i.name == "Audio1":
			i.play()
	
	var tween = create_tween().set_loops()
	tween.tween_property(interact_label, "position:y", interact_label.position.y - 5, 0.6)
	tween.tween_property(interact_label, "position:y", interact_label.position.y, 0.6)
	

func _on_character_detection_zone_body_entered(body: Node2D) -> void:
	print("Something entered the zone: ", body.name)
	if body.is_in_group("player"):
		interact_label.show()

func _on_character_detection_zone_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		interact_label.hide()
