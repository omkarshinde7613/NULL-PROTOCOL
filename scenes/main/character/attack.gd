extends State

@export var ground_state : State

func on_enter():
	# Condition: Stop and prevent running
	can_move = false
	character.velocity.x = 0
	playback.travel("attack1")

# Ensure this signal is connected from your AnimationTree (Image 9)
func _on_animation_tree_animation_finished(anim_name):
	if anim_name == "attack1" or anim_name == "attack2":
		next_state = ground_state

func on_exit():
	# Restore movement when exiting attack
	can_move = true
