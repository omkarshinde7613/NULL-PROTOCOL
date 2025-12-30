extends CharacterBody2D

@onready var animation_tree : AnimationTree = $AnimationTree
@onready var state_machine : CharacterStateMachine = $CharacterStateMachine
@onready var sprite : Sprite2D = $Sprite2D

var direction : Vector2 = Vector2.ZERO
const SPEED = 200.0
# Fix for Image 1: Use project settings for gravity if the function is missing
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

func _ready():
	animation_tree.active = true

func _physics_process(delta):
	# Apply Gravity
	if not is_on_floor():
		velocity.y += gravity * delta

	direction = Input.get_vector("left", "right", "up", "down")
	
	# Condition: Only move if state allows it. If attacking, check_if_can_move() will be false.
	if direction.x != 0 and state_machine.check_if_can_move():
		velocity.x = direction.x * SPEED
	else:
		# Forces a complete stop during attacks
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	update_facing_direction()
	update_animation_parameters()

func update_facing_direction():
	if direction.x > 0:
		sprite.flip_h = false
	elif direction.x < 0:
		sprite.flip_h = true

func update_animation_parameters():
	# CRITICAL: This MUST match the name of the BlendSpace in your AnimationTree (Image 11)
	# In your Image 11, the node is named "move".
	animation_tree.set("parameters/move/blend_position", direction.x)
