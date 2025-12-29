extends State
class_name LandingState

@export var ground_state: State
@export var landing_animation_name := "jump_end"

var finished := false

func on_enter():
	finished = false
	playback.travel(landing_animation_name)

func state_process(delta):
	if finished:
		next_state = ground_state

func on_animation_finished(anim_name: StringName):
	if anim_name == landing_animation_name:
		finished = true
