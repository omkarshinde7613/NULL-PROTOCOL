extends State
class_name AirState

@export var landing_state : State
@export var double_jump_animation : String = "double_jump"
var has_double_jumped : bool = false

func on_enter():
	has_double_jumped = false # Reset when entering air

func state_process(_delta):
	# If we touch the ground, go to landing state
	if character.is_on_floor():
		next_state = landing_state

func state_input(event : InputEvent):
	if Input.is_action_just_pressed("jump") and not has_double_jumped:
		double_jump()

func double_jump():
	character.velocity.y = -150.0 # Upward force
	playback.travel(double_jump_animation)
	has_double_jumped = true
