extends State

class_name LandingState

@export var landing_animation_name : String = "jump_end"
@export var ground_state : State

func on_enter():
	playback.travel(landing_animation_name)

func state_process(delta):
	if character.is_on_floor():
		next_state = ground_state
