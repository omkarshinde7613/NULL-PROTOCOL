extends State
class_name AttackState

@export var return_ground_state: State
@export var return_air_state: State
@export var attack1 := "attack1"
@export var attack2 := "attack2"

var combo := false

func on_enter():
	combo = false
	playback.travel(attack1)

func state_input(event):
	if event.is_action_pressed("attack"):
		combo = true

func on_animation_finished(anim_name):
	if anim_name == attack1 and combo:
		playback.travel(attack2)
	elif anim_name == attack1 or anim_name == attack2:
		next_state = return_ground_state if character.is_on_floor() else return_air_state
