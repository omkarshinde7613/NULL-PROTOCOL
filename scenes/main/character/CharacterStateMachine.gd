extends Node
class_name CharacterStateMachine

@export var character : CharacterBody2D
@export var animation_tree : AnimationTree
@export var current_state : State

var states : Array[State] = []

func _ready():
	# Fix for Image 3: Check if assigned in Inspector
	if animation_tree == null:
		push_error("AnimationTree not assigned in Inspector for CharacterStateMachine!")
		return

	for child in get_children():
		if child is State:
			states.append(child)
			child.character = character
			child.playback = animation_tree["parameters/playback"]
		else:
			push_warning("Child " + child.name + " is not a State")

func _physics_process(delta):
	if current_state.next_state != null:
		switch_states(current_state.next_state)
	
	current_state.state_process(delta)

# Fix for Image 4: Define the missing function
func check_if_can_move():
	return current_state.can_move

func switch_states(new_state : State):
	if current_state != null:
		current_state.on_exit()
		current_state.next_state = null
	
	current_state = new_state
	current_state.on_enter()
	
func _input(event : InputEvent):
	# Check if current_state exists and has the function before calling it
	if current_state and current_state.has_method("state_input"):
		current_state.state_input(event)
