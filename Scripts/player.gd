extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var jumping = false
const JUMP_COOLDOWN = 0.3
var current_jump_period = 0

var freeze_period = 20
var current_time = 0

func _ready():
	$Pivot/AnimatedSprite2D.play("idle")
	$Camera2D.zoom = Vector2(3, 3) 

func _physics_process(delta: float) -> void:
	current_time += delta
	if current_jump_period:
		current_jump_period -= delta
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		$Pivot/AnimatedSprite2D.play("jumping")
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
			# $AnimatedSprite2D.flip_h = true
			$Pivot.scale.x = -1
		else:
			# $AnimatedSprite2D.flip_h = false
			$Pivot.scale.x = 1
		velocity.x = direction * SPEED
		if not jumping:
			$Pivot/AnimatedSprite2D.play("walking")
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		if not jumping:
			$Pivot/AnimatedSprite2D.play("idle")
	if current_time < freeze_period:
		velocity = Vector2(0,100)
	move_and_slide()

# This is for level 3! Equipping items
func equip_accessory(item_scene: PackedScene):
	var item = item_scene.instantiate()
	var slot_name = item.target_slot
	
	var target_node = get_node("%" + slot_name)
	
	if target_node:
		print("Found slot: ", slot_name)
		if target_node.get_child_count() == 0:
			target_node.add_child(item)
			trigger_dialogue(slot_name)
	else:
		print("ERROR: Could not find a Unique Name node for: ", slot_name)

func trigger_dialogue(slot):
	if slot == "Eyes":
		print("Erm...Actually!")
	elif slot == "Head":
		print("I tip my hat to you.")
	elif slot == "Hand":
		print("Finally! My Waifu!")
