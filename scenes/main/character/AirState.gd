extends State
class_name AirState

@export var landing_state: State
@export var attack_state: State
@export var double_jump_velocity := -165.0
@export var double_jump_animation := "double_jump"

var has_double_jumped := false

func on_enter():
	has_double_jumped = false

func state_process(delta):
	if character.is_on_floor():
		next_state = landing_state

func state_input(event: InputEvent):
	if event.is_action_pressed("jump") and not has_double_jumped:
		character.velocity.y = double_jump_velocity
		playback.travel(double_jump_animation)
		has_double_jumped = true

	if event.is_action_pressed("attack"):
		next_state = attack_state
