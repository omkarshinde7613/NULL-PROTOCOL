extends CharacterBody2D

@export var speed : float = 150.0
@export var  jump_velocity : float = -150.0
@export var double_jump_velocity : float = -100

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var has_double_jumped : bool = false

func _physics_process(delta):
	# Gravity
	if not is_on_floor():
		velocity.y += gravity * delta
	else:
		has_double_jumped = false

	# Jump (SPACE / ui_accept)
	if Input.is_action_just_pressed("jump") :
		if is_on_floor():
			velocity.y = jump_velocity
		elif not has_double_jumped:
			velocity.y = double_jump_velocity
			has_double_jumped = true
			
			

	# Left / Right movement (A / D or arrows)
	var direction = Input.get_axis("left", "right")
	if direction != 0:
		velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)

	# Apply movement
	move_and_slide()
