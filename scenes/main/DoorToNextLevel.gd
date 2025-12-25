extends Area2D

@export var next_scene: String = "res://level2city.tscn"

func _on_body_entered(body):
	if body.name == "Nova":
		get_tree().change_scene_to_file(next_scene)
