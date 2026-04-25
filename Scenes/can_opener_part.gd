extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0

func _physics_process(delta: float) -> void:
	rotation_degrees += -50 * delta
	var collision_info = move_and_collide(Vector2(0,0))
	if collision_info:
		visible=false
		#$Sprite2D.visible = false
		$CollisionPolygon2D.disabled = true
		print("collided")
		#go to jumpscare
		get_tree().change_scene_to_file("res://Scenes/jumpscare.tscn")
