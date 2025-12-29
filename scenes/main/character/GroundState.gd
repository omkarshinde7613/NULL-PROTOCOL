extends State
class_name GroundState

@export var air_state: State
@export var attack_state: State
@export var jump_velocity := -165.0
@export var jump_animation := "jump_start"

func state_process(delta):
	if not character.is_on_floor():
		next_state = air_state

func state_input(event: InputEvent):
	if event.is_action_pressed("jump"):
		character.velocity.y = jump_velocity
		playback.travel(jump_animation)
		next_state = air_state

	if event.is_action_pressed("attack"):
		next_state = attack_state
