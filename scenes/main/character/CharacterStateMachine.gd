extends Node
class_name CharacterStateMachine

@export var character: CharacterBody2D
@export var animation_tree: AnimationTree
@export var current_state: State

func _ready():
	for child in get_children():
		if child is State:
			child.character = character
			child.playback = animation_tree["parameters/playback"]

func _physics_process(delta):
	if current_state.next_state:
		switch_state(current_state.next_state)

	current_state.state_process(delta)

func _input(event):
	current_state.state_input(event)

func switch_state(new_state: State):
	current_state.on_exit()
	current_state.next_state = null
	current_state = new_state
	current_state.on_enter()

func can_move() -> bool:
	return current_state.can_move
