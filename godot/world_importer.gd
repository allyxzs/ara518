## ARA 518 JSON bridge for Godot 4.
## Attach to a Node and call load_world("res://world.json") after copying the export.
extends Node
class_name Ara518WorldImporter

var world: Dictionary = {}

func load_world(path: String) -> Dictionary:
	if not FileAccess.file_exists(path):
		push_error("ARA 518: world file not found: %s" % path)
		return {}
	var file := FileAccess.open(path, FileAccess.READ)
	var parsed: Variant = JSON.parse_string(file.get_as_text())
	if not parsed is Dictionary or parsed.get("schema") != "ara518.world.v1":
		push_error("ARA 518: unsupported or invalid world schema")
		return {}
	world = parsed
	return world

func get_node_by_id(node_id: String) -> Dictionary:
	for item in world.get("graph", {}).get("nodes", []):
		if item.get("id") == node_id:
			return item
	return {}

func is_location_destroyed(node_id: String) -> bool:
	return get_node_by_id(node_id).get("status", "") == "destroyed"

func get_missions_at(location_name: String) -> Array:
	var result: Array = []
	for mission in world.get("missions", []):
		if mission.get("location", "") == location_name:
			result.append(mission)
	return result
