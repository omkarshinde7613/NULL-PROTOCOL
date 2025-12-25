extends State

class_name AttackState

@export var return_state : State
@export var return_animation_node : String = "move"
@export var attack1_name : String = "attack1"
@export var attack2_name : String = "attack2"
@export var attack2_node : String = "attack2_node"

@onready var timer: Timer = $Timer

func on_enter():
	timer.stop()
	playback.travel(attack1_name)

func state_input(event: InputEvent):
	if(event.is_action_pressed("attack")):
		timer.start()

func _on_animation_tree_animation_finished(anim_name: StringName) -> void:
	if(anim_name == attack1_name):
		if(timer.is_stopped()):
			next_state = return_state
			playback.travel(return_animation_node)
		else:
			timer.stop()
			playback.travel(attack2_name)
		
	elif(anim_name == attack2_name):
		next_state = return_state
		playback.travel(return_animation_node)
