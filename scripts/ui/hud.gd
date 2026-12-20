extends CanvasLayer

var prompt_label: Label
var dialogue_panel: Panel
var speaker_label: Label
var dialogue_label: Label
var active_lines: Array[String] = []
var line_index: int = 0
var dialogue_open := false
var dialogue_opened_frame: int = -1

func _ready() -> void:
	_build_ui()
	var player := get_parent().get_node("Player")
	var interactor := player.get_node("Interactor")
	interactor.nearby_interactable_changed.connect(_on_nearby_changed)
	interactor.interaction_requested.connect(_on_interaction_requested)

func _process(_delta: float) -> void:
	if dialogue_open and Engine.get_process_frames() > dialogue_opened_frame and Input.is_action_just_pressed("interact"):
		_advance_dialogue()
	elif dialogue_open and Engine.get_process_frames() > dialogue_opened_frame and Input.is_action_just_pressed("ui_cancel"):
		_close_dialogue()

func _build_ui() -> void:
	prompt_label = Label.new()
	prompt_label.position = Vector2(12, 326)
	prompt_label.add_theme_color_override("font_color", Color("#fff0cb"))
	prompt_label.add_theme_color_override("font_shadow_color", Color("#263b36"))
	prompt_label.add_theme_constant_override("shadow_offset_x", 1)
	prompt_label.add_theme_constant_override("shadow_offset_y", 1)
	add_child(prompt_label)

	dialogue_panel = Panel.new()
	dialogue_panel.position = Vector2(12, 260)
	dialogue_panel.size = Vector2(616, 88)
	dialogue_panel.visible = false
	var style := StyleBoxFlat.new()
	style.bg_color = Color("#263b36")
	style.border_color = Color("#d9bd88")
	style.set_border_width_all(2)
	style.set_corner_radius_all(2)
	dialogue_panel.add_theme_stylebox_override("panel", style)
	add_child(dialogue_panel)

	speaker_label = Label.new()
	speaker_label.position = Vector2(12, 7)
	speaker_label.add_theme_color_override("font_color", Color("#e9c78f"))
	dialogue_panel.add_child(speaker_label)

	dialogue_label = Label.new()
	dialogue_label.position = Vector2(12, 30)
	dialogue_label.size = Vector2(590, 38)
	dialogue_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	dialogue_label.add_theme_color_override("font_color", Color("#f6f0df"))
	dialogue_panel.add_child(dialogue_label)

func _on_nearby_changed(target: Node2D) -> void:
	if not dialogue_open:
		prompt_label.text = "[E] " + target.get_interaction_text() if target != null else ""

func _on_interaction_requested(target: Node2D) -> void:
	if dialogue_open or target == null:
		return
	if target.has_method("interact"):
		target.interact()

func show_dialogue(speaker: String, lines: Array[String]) -> void:
	if lines.is_empty():
		return
	active_lines = lines
	line_index = 0
	speaker_label.text = speaker
	dialogue_label.text = active_lines[line_index]
	dialogue_panel.visible = true
	prompt_label.text = "[E] Next     [Esc] Close"
	dialogue_open = true
	dialogue_opened_frame = Engine.get_process_frames()

func _advance_dialogue() -> void:
	line_index += 1
	if line_index >= active_lines.size():
		_close_dialogue()
	else:
		dialogue_label.text = active_lines[line_index]

func _close_dialogue() -> void:
	dialogue_open = false
	dialogue_panel.visible = false
	active_lines.clear()
	prompt_label.text = ""
