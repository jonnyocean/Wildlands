extends StaticBody2D
class_name WorldNPC

signal dialogue_requested(speaker: String, lines: Array[String])

@export var display_name: String = "Wanderer"
@export_multiline var dialogue: Array[String] = ["The path ahead is quiet today."]

func get_interaction_text() -> String:
	return "Talk to %s" % display_name

func interact() -> void:
	dialogue_requested.emit(display_name, dialogue)

func _draw() -> void:
	draw_rect(Rect2(-6, -8, 12, 13), Color("#344b4b"))
	draw_rect(Rect2(-5, -13, 10, 8), Color("#d9ad83"))
	draw_rect(Rect2(-6, -15, 12, 4), Color("#b77a4b"))
	draw_rect(Rect2(-4, -11, 2, 2), Color("#263b36"))
	draw_rect(Rect2(2, -11, 2, 2), Color("#263b36"))
	draw_rect(Rect2(-5, 5, 4, 4), Color("#493b35"))
	draw_rect(Rect2(1, 5, 4, 4), Color("#493b35"))
