extends RefCounted
class_name BagSystem

const BAG_DATA: Dictionary = {
	"field_bag": {
		"name": "Полевая сумка",
		"main_capacity": 20,
		"mounts": ["left", "right"]
	},
	"large_field_bag": {
		"name": "Большая полевая сумка",
		"main_capacity": 32,
		"mounts": ["left", "right", "back"]
	}
}

const ATTACHMENT_DATA: Dictionary = {
	"medical_pouch": {
		"name": "Медицинский подсумок",
		"mount": "left",
		"storage_type": "medicine",
		"capacity": 8
	},
	"tool_roll": {
		"name": "Подсумок для инструментов",
		"mount": "right",
		"storage_type": "tool",
		"capacity": 12
	},
	"scroll_case": {
		"name": "Футляр для свитков",
		"mount": "back",
		"storage_type": "scroll",
		"capacity": 6
	},
	"universal_pouch": {
		"name": "Универсальный карман",
		"mount": "left",
		"storage_type": "universal",
		"capacity": 6
	}
}

static func build_sections(bag_id: String, installed: Dictionary) -> Dictionary:
	if not BAG_DATA.has(bag_id):
		return {}
	var bag: Dictionary = BAG_DATA[bag_id]
	var sections: Dictionary = {
		"main": {
			"capacity": int(bag.get("main_capacity", 0)),
			"storage_type": "any",
			"attachment_id": ""
		}
	}
	for mount in installed:
		var attachment_id := str(installed[mount])
		if not ATTACHMENT_DATA.has(attachment_id):
			continue
		var attachment: Dictionary = ATTACHMENT_DATA[attachment_id]
		if str(attachment.get("mount", "")) != str(mount):
			continue
		var section_id := str(mount)
		sections[section_id] = {
			"capacity": int(attachment.get("capacity", 0)),
			"storage_type": str(attachment.get("storage_type", "universal")),
			"attachment_id": attachment_id
		}
	return sections

static func get_used_capacity(items: Array) -> int:
	var used := 0
	for item in items:
		if item is Dictionary:
			used += maxi(0, int(item.get("quantity", 1)))
	return used

static func can_accept(item: Dictionary, section: Dictionary, current_items: Array) -> bool:
	var storage_type := str(section.get("storage_type", "any"))
	var item_type := str(item.get("storage_type", "material"))
	if storage_type != "any" and storage_type != "universal" and storage_type != item_type:
		return false
	var capacity := int(section.get("capacity", 0))
	var amount := maxi(1, int(item.get("quantity", 1)))
	return get_used_capacity(current_items) + amount <= capacity

static func find_destination(item: Dictionary, sections: Dictionary, contents: Dictionary, excluded_section: String = "") -> String:
	var item_type := str(item.get("storage_type", "material"))
	for section_id in sections:
		if str(section_id) == excluded_section:
			continue
		var section: Dictionary = sections[section_id]
		if str(section.get("storage_type", "")) == item_type:
			var current: Array = contents.get(section_id, [])
			if can_accept(item, section, current):
				return str(section_id)
	for section_id in sections:
		if str(section_id) == excluded_section:
			continue
		var section: Dictionary = sections[section_id]
		if str(section.get("storage_type", "")) == "universal":
			var current: Array = contents.get(section_id, [])
			if can_accept(item, section, current):
				return str(section_id)
	if sections.has("main") and excluded_section != "main":
		var main_section: Dictionary = sections["main"]
		var main_items: Array = contents.get("main", [])
		if can_accept(item, main_section, main_items):
			return "main"
	return ""

static func insert_item(item: Dictionary, sections: Dictionary, contents: Dictionary) -> Dictionary:
	var destination := find_destination(item, sections, contents)
	if destination.is_empty():
		return {"ok": false, "reason": "Нет свободного подходящего отсека."}
	var updated: Dictionary = contents.duplicate(true)
	var target: Array = updated.get(destination, []).duplicate(true)
	target.append(item.duplicate(true))
	updated[destination] = target
	return {"ok": true, "section": destination, "contents": updated}

static func plan_remove_attachment(section_id: String, sections: Dictionary, contents: Dictionary) -> Dictionary:
	if not sections.has(section_id):
		return {"ok": false, "reason": "Отсек не найден."}
	var updated_sections: Dictionary = sections.duplicate(true)
	updated_sections.erase(section_id)
	var updated_contents: Dictionary = contents.duplicate(true)
	var moving: Array = updated_contents.get(section_id, []).duplicate(true)
	updated_contents.erase(section_id)
	var moves: Array[Dictionary] = []
	for item_variant in moving:
		if not item_variant is Dictionary:
			return {"ok": false, "reason": "В отсеке обнаружена некорректная запись предмета."}
		var item: Dictionary = item_variant
		var destination := find_destination(item, updated_sections, updated_contents)
		if destination.is_empty():
			return {"ok": false, "reason": "Недостаточно места для безопасного снятия обвеса."}
		var target: Array = updated_contents.get(destination, []).duplicate(true)
		target.append(item.duplicate(true))
		updated_contents[destination] = target
		moves.append({"item_id": str(item.get("item_id", "")), "to": destination})
	return {
		"ok": true,
		"sections": updated_sections,
		"contents": updated_contents,
		"moves": moves
	}

static func can_remove_attachment(section_id: String, sections: Dictionary, contents: Dictionary) -> bool:
	return bool(plan_remove_attachment(section_id, sections, contents).get("ok", false))
