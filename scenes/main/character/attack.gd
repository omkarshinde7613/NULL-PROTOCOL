extends State

@export var ground_state : State
var combo_step : int = 0

func on_enter():
	# Stop movement immediately
	can_move = false
	character.velocity.x = 0
	
	# Start the first attack
	combo_step = 1
	playback.travel("attack1") #

func state_input(event : InputEvent):
	# Use the "attack" action from your Input Map
	if event.is_action_pressed("attack"):
		if combo_step == 1:
			combo_step = 2

# This is already connected to both Attack and Landing
func _on_animation_tree_animation_finished(anim_name):
	if anim_name == "attack1":
		if combo_step == 2:
			playback.travel("attack2") #
		else:
			next_state = ground_state
			
	if anim_name == "attack2":
		next_state = ground_state

func on_exit():
	# Allow movement again
	can_move = true
	combo_step = 0
