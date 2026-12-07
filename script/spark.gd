extends CharacterBody2D

signal buttlet_hit

func _process(delta: float):
	rotation_degrees += 90 * delta
	rotation_degrees = fmod(rotation_degrees, 360.0)

func _physics_process(_delta: float) -> void:
	pass


func _on_area_2d_body_entered(_body: Node2D) -> void:
	if _body.name == "bullets":
		print("spark")
		emit_signal("buttlet_hit")
