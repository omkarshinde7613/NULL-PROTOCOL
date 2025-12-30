extends Node
class_name State

# Condition: We use this to stop/start movement
@export var can_move : bool = true

var character : CharacterBody2D
var playback : AnimationNodeStateMachinePlayback
var next_state : State

func state_process(_delta):
	pass

func on_enter():
	pass

func on_exit():
	pass
