extends CharacterBody2D
class_name PlayerController

@export var move_speed: float = 112.0

var facing: Vector2 = Vector2.DOWN

func _physics_process(_delta: float) -> void:
	var input_vector := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	if input_vector.length_squared() > 0.0:
		facing = input_vector.normalized()
	velocity = input_vector * move_speed
	move_and_slide()
	queue_redraw()

func _draw() -> void:
	# Small original placeholder adventurer, drawn at a consistent 1x pixel scale.
	draw_rect(Rect2(-6, -3, 12, 10), Color("#263b36"))
	draw_rect(Rect2(-5, -7, 10, 8), Color("#d7a36f"))
	draw_rect(Rect2(-6, -9, 12, 4), Color("#4e6e91"))
	draw_rect(Rect2(-4, -6, 2, 2), Color("#263b36"))
	draw_rect(Rect2(2, -6, 2, 2), Color("#263b36"))
	draw_rect(Rect2(-5, 6, 4, 4), Color("#493b35"))
	draw_rect(Rect2(1, 6, 4, 4), Color("#493b35"))
