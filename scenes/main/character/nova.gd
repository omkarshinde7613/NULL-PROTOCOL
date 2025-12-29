extends CharacterBody2D

@export var speed := 170.0

@onready var sprite := $Sprite2D
@onready var state_machine := $CharacterStateMachine
@onready var animation_tree := $AnimationTree

var gravity:float= ProjectSettings.get_setting("physics/2d/default_gravity")

func _ready():
	animation_tree.active = true

func _physics_process(delta):
	if not is_on_floor():
		velocity.y += gravity * delta

	var dir := Input.get_axis("left", "right")

	if state_machine.can_move():
		velocity.x = dir * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)

	move_and_slide()

	sprite.flip_h = dir < 0
	animation_tree.set("parameters/run/blend_position", abs(dir))
