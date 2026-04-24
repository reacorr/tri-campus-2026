extends CharacterBody2D

"""
the fish is going to start by going to the right
"""

@export var SPEED = 10.0
@export var time_walking = 5.0
var direction = 1
var current_time = 0.0

func _ready() -> void:
	$AnimatedSprite2D.play("default")

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		velocity.y = min(100, velocity.y)
	velocity.x = direction * SPEED
	current_time += delta
	if current_time >= time_walking:
		current_time = 0
		direction *= -1
	move_and_slide()
	for index in get_slide_collision_count():
		var collision := get_slide_collision(index)
		var body := collision.get_collider()
		#print("Collided with: ", body.name)
		if (body.name == "Cat" or body.name == "Cat2"):
			get_tree().reload_current_scene()
