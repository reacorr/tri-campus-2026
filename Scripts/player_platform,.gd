extends StaticBody2D

# Called when the node enters the scene tree for the first time.
func _ready():
	var num = randi() % 2
	if num == 0:
		$Sprite2D.play("idle-platform")
	else: 
		$Sprite2D.play("jump-platform")
