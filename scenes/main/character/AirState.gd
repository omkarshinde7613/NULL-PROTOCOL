extends State
class_name AirState

@export var ground_state : State
@export var landing_state : State
@export var double_jump_velocity : float = -100.0
@export var double_jump_animation : String = "double_jump"

var has_double_jumped : bool = false

func state_process(delta):
	if character.is_on_floor():
		next_state = landing_state

func state_input(event : InputEvent):
	if event.is_action_pressed("jump") and not has_double_jumped:
		double_jump()

func double_jump():
	character.velocity.y = double_jump_velocity
	has_double_jumped = true
	playback.travel(double_jump_animation)

func on_exit():
	if next_state == ground_state or next_state == landing_state:
		has_double_jumped = false
