extends TextureButton

@export var flee_speed: float = 800.0
@export var detection_radius: float = 250.0
@export var duration: float = 5.0 # 5 seconds

var is_moving: bool = true
var original_position: Vector2
var return_tween: Tween

func _ready() -> void:
	# Storing the original position
	original_position = global_position
	
	# Starting the 5 second timer
	get_tree().create_timer(duration).timeout.connect(_on_move_timeout)
	self.pressed.connect(func(): is_moving = false)

func _process(delta: float) -> void:
	# Only move when the mouse is near
	if not is_moving:
		return
	
	var mouse_pos = get_global_mouse_position()
	var button_pos = global_position + (size / 2)
	
	if mouse_pos.distance_to(button_pos) < detection_radius:
		var direction = (button_pos - mouse_pos).normalized()
		global_position += direction * flee_speed * delta
		_keep_on_screen()

func _on_move_timeout() -> void:
	is_moving = false
	
	# Animiating it to go back to the original spot
	return_tween = create_tween()
	return_tween.set_trans(Tween.TRANS_BACK)
	return_tween.set_ease(Tween.EASE_OUT)
	return_tween.tween_property(self, "global_position", original_position, 1.0)

func _on_start_pressed() -> void:
	# If they click on it mid tween, stop the animation
	if return_tween and return_tween.is_running():
		return_tween.kill()

func _keep_on_screen() -> void:
	var screen_size = get_viewport_rect().size
	global_position.x = clamp(global_position.x, 0, screen_size.x - size.x)
	global_position.y = clamp(global_position.y, 0, screen_size.y - size.y)
