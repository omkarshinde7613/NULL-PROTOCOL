extends Camera2D

@export var lock_y := true
var fixed_y := 0.0

func _ready():
	fixed_y = global_position.y

func _process(delta):
	if lock_y:
		global_position.y = fixed_y
