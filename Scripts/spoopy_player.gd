extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -800.0
var jumping = false
const JUMP_COOLDOWN = 0.3
var current_jump_period = 0

var sounds : Array[Node]
var freeze_period = 30
var current_time = 0

func _ready():
	$AnimatedSprite2D.play("idle-spoopy")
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
		$AnimatedSprite2D.play("jump")
	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		jumping = true
		current_jump_period = JUMP_COOLDOWN
	if is_on_floor() and current_jump_period <= 0:
		jumping = false

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		if direction < 0:
			$AnimatedSprite2D.flip_h = true
		else:
			$AnimatedSprite2D.flip_h = false
		velocity.x = direction * SPEED
		if not jumping:
			$AnimatedSprite2D.play("run")
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		if not jumping:
			$AnimatedSprite2D.play("idle-spoopy")
	if current_time < freeze_period:
		velocity = Vector2(0,1000)
	move_and_slide()
