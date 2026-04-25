extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var jumping = false
const JUMP_COOLDOWN = 0.3
var current_jump_period = 0

var gravity_scale = 1
var sounds : Array[Node]

var has_played_second_audio = false

var freeze_period = 20
var current_time = 0

func _ready():
	$AnimatedSprite2D.play("idle")
	sounds = get_tree().get_nodes_in_group("sound")
	for i in sounds:
		if i.name == "FirstSound":
			i.play()
			
	$Camera2D.zoom = Vector2(3, 3) 

func _physics_process(delta: float) -> void:
	current_time += delta
	
	if position.x > 40 or gravity_scale == -1:
		if not has_played_second_audio:
			has_played_second_audio = true
			for i in sounds:
				if i.name == "SecondSound":
					i.play()
		up_direction = Vector2(0,1)
		gravity_scale = -1
		rotation_degrees = 180
	if current_jump_period:
		current_jump_period -= delta
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta * gravity_scale
		$AnimatedSprite2D.play("jumping")
	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY * gravity_scale
		jumping = true
		current_jump_period = JUMP_COOLDOWN
	if is_on_floor() and current_jump_period <= 0:
		jumping = false

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	var gravity_normal = gravity_scale == 1
	if gravity_normal:
		direction *= -1
	if direction:
		if direction < 0:
			$AnimatedSprite2D.flip_h = true and gravity_normal
		else:
			$AnimatedSprite2D.flip_h = false or not gravity_normal
		velocity.x = direction * SPEED
		if not jumping:
			$AnimatedSprite2D.play("walking")
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		if not jumping:
			$AnimatedSprite2D.play("idle")
				
	if position.x > 363:
		if not get_tree().get_first_node_in_group("can_opener").is_visible():
			get_tree().change_scene_to_file("res://Scenes/level_2.tscn")
	if current_time < freeze_period:
		velocity = Vector2(0,100)
	move_and_slide()
