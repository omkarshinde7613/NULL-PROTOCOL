extends State
class_name GroundState

@export var jump_velocity: float = -150.0
@export var air_state : State
@export var jump_animation : String = "jump_start"
@export var move_animation : String = "move"   

func on_enter():
	playback.travel(move_animation)

func state_input(event : InputEvent):
	if event.is_action_pressed("jump"):
		jump()

func jump():
	character.velocity.y = jump_velocity
	next_state = air_state
	playback.travel(jump_animation)
