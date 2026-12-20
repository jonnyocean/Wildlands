extends Area2D
class_name PlayerInteractor

signal nearby_interactable_changed(target: Node2D)
signal interaction_requested(target: Node2D)

var nearby: Array[Node2D] = []

func _ready() -> void:
	area_entered.connect(_on_area_entered)
	area_exited.connect(_on_area_exited)

func _process(_delta: float) -> void:
	nearby = nearby.filter(func(item): return is_instance_valid(item))
	var target := _get_best_target()
	nearby_interactable_changed.emit(target)
	if target != null and Input.is_action_just_pressed("interact"):
		interaction_requested.emit(target)

func _get_best_target() -> Node2D:
	if nearby.is_empty():
		return null
	var best: Node2D = null
	var best_distance := INF
	for item in nearby:
		var distance := global_position.distance_squared_to(item.global_position)
		if distance < best_distance:
			best_distance = distance
			best = item
	return best

func _on_area_entered(area: Area2D) -> void:
	var target := area.get_parent()
	if target != null and target.has_method("get_interaction_text") and not nearby.has(target):
		nearby.append(target)

func _on_area_exited(area: Area2D) -> void:
	var target := area.get_parent()
	nearby.erase(target)
