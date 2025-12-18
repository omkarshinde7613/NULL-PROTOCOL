extends CharacterBody2D

@export var speed: float = 150.0
@onready var sprite : Sprite2D = $Sprite2D
@onready var animation_tree : AnimationTree = $AnimationTree
@onready var state_machine : CharacterStateMachinne = $CharacterStateMachinne
 

var gravity: float = ProjectSettings.get_setting("physics/2d/default_gravity")

var has_double_jumped := false
var animation_locked := false
var direction := Vector2.ZERO
var was_in_air := false
var just_landed := false

func _ready():
	animation_tree.active = true


func _physics_process(delta):
	#  GRAVITY 
	if not is_on_floor():
		velocity.y += gravity * delta
		was_in_air = true
	else:
		has_double_jumped = false

		if was_in_air:
			just_landed = true
			land()

		was_in_air = false

	#  MOVEMENT 
	direction = Input.get_vector("left", "right", "up", "down")

	if direction.x != 0 && state_machine.check_if_can_move:
		velocity.x = direction.x * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)

	move_and_slide()

	update_animation()
	update_facing_direction()


#  ANIMATIONS 
func update_animation():
	animation_tree.set("parameters/move/blend_position", direction.x)
	
	if animation_locked:
		return

	#if not is_on_floor() and not just_landed:
		#animated_sprite.play("jump_loop")
	#elif direction.x != 0:
		#animated_sprite.play("run")
	#else:
		#animated_sprite.play("idle")


func update_facing_direction():
	if direction.x > 0:
		sprite.flip_h = false
	elif direction.x < 0:
		sprite.flip_h = true


# ACTIONS 





func land():
	#animated_sprite.play("jump_end")
	animation_locked = true


#  ANIMATION CALLBACK 
#func _on_animated_sprite_2d_animation_finished():
	#if ["jump_start", "jump_double", "jump_end"].has(animated_sprite.animation):
		#just_landed = false
