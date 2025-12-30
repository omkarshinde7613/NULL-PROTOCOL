extends State

@export var ground_state : State
@export var landing_animation_name : String = "jump_end"

func on_enter():
	# Play the landing animation defined in your AnimationTree
	playback.travel(landing_animation_name)

# FIX: Added the missing function to stop the crash
func state_input(_event : InputEvent):
	pass

# This handles the transition back to Ground once the animation is done
func _on_animation_tree_animation_finished(anim_name):
	if anim_name == landing_animation_name:
		next_state = ground_state
