extends State
class_name GroundState

@export var air_state : State
@export var jump_animation : String = "jump_start"

func state_input(event : InputEvent):
	if Input.is_action_just_pressed("jump"):
		jump()

func jump():
	character.velocity.y = -160.0 # Initial jump force
	playback.travel(jump_animation)
	next_state = air_state
