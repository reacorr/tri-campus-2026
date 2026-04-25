extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var jumping = false
const JUMP_COOLDOWN = 0.3
var current_jump_period = 0

var sounds : Array[Node]
var freeze_period = 20
var current_time = 0

func _ready():
	$Camera2D.zoom = Vector2(1, 1) 
	sounds = get_tree().get_nodes_in_group("sound")
	for i in sounds:
		if i.name == "FirstAudio":
			i.play()

func _physics_process(delta: float) -> void:
	current_time += delta
	if current_jump_period:
		current_jump_period -= delta
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		#$AnimatedSprite2D.play("jumping")
	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		jumping = true
		current_jump_period = JUMP_COOLDOWN
	if is_on_floor() and current_jump_period <= 0:
		jumping = false
		
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		if direction < 0:
			$platform.flip_v = true
		else:
			$platform.flip_v = false
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	if current_time < freeze_period:
		velocity = Vector2(0,100)
	move_and_slide()

func respawn_player():
	global_position = Vector2(100, 100) 
	velocity = Vector2.ZERO
