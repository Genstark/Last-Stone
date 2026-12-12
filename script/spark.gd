extends CharacterBody2D

signal buttlet_hit
signal direction_changed(direction: int)

var direction := 1
var move := false
var speed := 1.0


func _process(delta: float):
	rotation_degrees += 90 * delta
	rotation_degrees = fmod(rotation_degrees, 360.0)

func _physics_process(_delta: float) -> void:
	if move:
		position.x += speed * direction

func spark_flip(dir: int):
	direction = dir
	direction_changed.emit(direction)

func _on_area_2d_body_entered(_body: Node2D) -> void:
	if _body.name == "bullets":
		emit_signal("buttlet_hit")
