extends Node2D

const NPC_SCENE: PackedScene = preload("res://scenes/npc.tscn")

const GRASS := Color("#78966a")
const GRASS_DARK := Color("#6c895f")
const PATH := Color("#c5ad7d")
const PATH_EDGE := Color("#a58d64")
const WATER := Color("#527f83")
const WATER_LIGHT := Color("#83aaa0")

func _ready() -> void:
	_build_collision()
	_spawn_npcs()
	queue_redraw()

func _draw() -> void:
	# Compact starting clearing in Verdant Vale. All artwork is original vector-like pixel blocks.
	draw_rect(Rect2(0, 0, 1024, 768), GRASS)
	for x in range(16, 1024, 48):
		for y in range(16, 768, 40):
			draw_rect(Rect2(x + ((y / 40) % 2) * 9, y, 3, 3), GRASS_DARK)
	# Winding village trail.
	draw_rect(Rect2(276, 0, 92, 768), PATH_EDGE)
	draw_rect(Rect2(284, 0, 76, 768), PATH)
	draw_rect(Rect2(284, 300, 470, 74), PATH_EDGE)
	draw_rect(Rect2(284, 308, 470, 58), PATH)
	# Pond and reeds.
	draw_rect(Rect2(690, 105, 180, 118), Color("#405f4e"))
	draw_rect(Rect2(698, 111, 164, 104), WATER)
	draw_rect(Rect2(714, 126, 54, 8), WATER_LIGHT)
	draw_rect(Rect2(780, 181, 42, 5), WATER_LIGHT)
	for reed in [Vector2(680, 130), Vector2(876, 170), Vector2(715, 232), Vector2(858, 225)]:
		draw_rect(Rect2(reed, Vector2(4, 12)), Color("#496b48"))
	# Simple buildings / points of interest.
	_draw_building(Vector2(130, 145), Color("#b87954"), "WAYFARER'S REST")
	_draw_building(Vector2(450, 120), Color("#8c7861"), "FIELD STATION")
	_draw_building(Vector2(485, 485), Color("#a66c4c"), "OLD MILL")
	# Forest border, tree clusters and boulders.
	for p in [Vector2(70, 70), Vector2(145, 55), Vector2(220, 95), Vector2(90, 280), Vector2(165, 350), Vector2(80, 500), Vector2(180, 610), Vector2(420, 650), Vector2(600, 650), Vector2(900, 360), Vector2(930, 470), Vector2(910, 590), Vector2(550, 45), Vector2(620, 55), Vector2(960, 90)]:
		_draw_tree(p)
	for p in [Vector2(220, 220), Vector2(590, 270), Vector2(820, 420), Vector2(380, 560), Vector2(760, 570)]:
		draw_rect(Rect2(p, Vector2(18, 14)), Color("#777b70"))
		draw_rect(Rect2(p + Vector2(3, 2), Vector2(10, 4)), Color("#a0a092"))
	# Path markers.
	draw_rect(Rect2(315, 395, 3, 12), Color("#e5d7ae"))
	draw_rect(Rect2(326, 395, 3, 12), Color("#e5d7ae"))
	draw_string(ThemeDB.fallback_font, Vector2(300, 426), "VERDANT VALE", HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color("#594e3b"))

func _draw_tree(p: Vector2) -> void:
	draw_rect(Rect2(p + Vector2(9, 19), Vector2(7, 13)), Color("#684c3a"))
	draw_rect(Rect2(p + Vector2(1, 5), Vector2(24, 19)), Color("#355d49"))
	draw_rect(Rect2(p + Vector2(5, 0), Vector2(17, 20)), Color("#477354"))
	draw_rect(Rect2(p + Vector2(8, 3), Vector2(7, 6)), Color("#668b60"))

func _draw_building(p: Vector2, roof: Color, sign_text: String) -> void:
	draw_rect(Rect2(p, Vector2(104, 68)), Color("#5d4d42"))
	draw_rect(Rect2(p + Vector2(4, 18), Vector2(96, 46)), Color("#d1bd91"))
	draw_rect(Rect2(p - Vector2(5, 5), Vector2(114, 28)), roof)
	draw_rect(Rect2(p + Vector2(42, 38), Vector2(18, 26)), Color("#72533e"))
	draw_rect(Rect2(p + Vector2(12, 28), Vector2(17, 15)), Color("#73949a"))
	draw_rect(Rect2(p + Vector2(76, 28), Vector2(14, 15)), Color("#73949a"))
	draw_string(ThemeDB.fallback_font, p + Vector2(5, -10), sign_text, HORIZONTAL_ALIGNMENT_LEFT, -1, 8, Color("#f3e7c9"))

func _build_collision() -> void:
	# Map boundaries and solid landmarks; the player controller remains map-agnostic.
	_add_wall(Rect2(-16, 0, 16, 768))
	_add_wall(Rect2(1024, 0, 16, 768))
	_add_wall(Rect2(0, -16, 1024, 16))
	_add_wall(Rect2(0, 768, 1024, 16))
	for p in [Vector2(70, 70), Vector2(145, 55), Vector2(220, 95), Vector2(90, 280), Vector2(165, 350), Vector2(80, 500), Vector2(180, 610), Vector2(420, 650), Vector2(600, 650), Vector2(900, 360), Vector2(930, 470), Vector2(910, 590), Vector2(550, 45), Vector2(620, 55), Vector2(960, 90)]:
		_add_wall(Rect2(p + Vector2(3, 10), Vector2(20, 15)))
	for p in [Vector2(220, 220), Vector2(590, 270), Vector2(820, 420), Vector2(380, 560), Vector2(760, 570)]:
		_add_wall(Rect2(p, Vector2(18, 14)))
	_add_wall(Rect2(130, 145, 104, 68))
	_add_wall(Rect2(450, 120, 104, 68))
	_add_wall(Rect2(485, 485, 104, 68))
	# Pond is a solid boundary.
	_add_wall(Rect2(690, 105, 180, 118))

func _add_wall(rect: Rect2) -> void:
	var body := StaticBody2D.new()
	body.position = rect.position + rect.size * 0.5
	var shape := CollisionShape2D.new()
	var rectangle := RectangleShape2D.new()
	rectangle.size = rect.size
	shape.shape = rectangle
	body.add_child(shape)
	add_child(body)

func _spawn_npcs() -> void:
	_add_npc(Vector2(385, 335), "Mira", ["The old paths through Verdant Vale are older than the village.", "Keep an eye out for unusual tracks near the pond."])
	_add_npc(Vector2(600, 330), "Tovin", ["I maintain the field station and map nearby wildlife.", "One day, I hope to chart every hidden trail in this valley."])
	_add_npc(Vector2(420, 455), "Elder Rowan", ["Welcome, wanderer. Take your time exploring.", "The Wildlands reward those who pay attention."])

func _add_npc(at: Vector2, speaker: String, lines: Array[String]) -> void:
	var npc := NPC_SCENE.instantiate()
	npc.position = at
	npc.display_name = speaker
	npc.dialogue = lines
	npc.dialogue_requested.connect(_on_npc_dialogue_requested)
	add_child(npc)

func _on_npc_dialogue_requested(speaker: String, lines: Array[String]) -> void:
	var hud := get_parent().get_node_or_null("HUD")
	if hud != null:
		hud.show_dialogue(speaker, lines)
