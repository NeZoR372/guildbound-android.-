extends RefCounted
class_name EquipmentSystem

const EQUIPMENT_SLOTS: Array[String] = [
	"main_weapon",
	"head",
	"body",
	"hands",
	"legs",
	"footwear",
	"forehead_protector",
	"accessory_1",
	"accessory_2",
	"bag"
]

const SLOT_LABELS: Dictionary = {
	"main_weapon": "Основное оружие",
	"head": "Голова",
	"body": "Корпус",
	"hands": "Руки",
	"legs": "Ноги",
	"footwear": "Обувь",
	"forehead_protector": "Протектор",
	"accessory_1": "Аксессуар 1",
	"accessory_2": "Аксессуар 2",
	"bag": "Сумка"
}

const ITEM_CATALOG: Dictionary = {
	"kunai": {
		"name": "Кунай",
		"type": "weapon",
		"slot": "main_weapon",
		"storage_type": "tool",
		"stackable": true,
		"max_stack": 20
	},
	"shuriken": {
		"name": "Сюрикен",
		"type": "weapon",
		"slot": "main_weapon",
		"storage_type": "tool",
		"stackable": true,
		"max_stack": 30
	},
	"soldier_pill": {
		"name": "Пилюля солдата",
		"type": "consumable",
		"storage_type": "medicine",
		"stackable": true,
		"max_stack": 10
	},
	"training_scroll": {
		"name": "Тренировочный свиток",
		"type": "material",
		"storage_type": "scroll",
		"stackable": true,
		"max_stack": 10
	},
	"iron_scrap": {
		"name": "Железный лом",
		"type": "material",
		"storage_type": "material",
		"stackable": true,
		"max_stack": 50
	}
}

static func get_empty_equipment() -> Dictionary:
	var result: Dictionary = {}
	for slot in EQUIPMENT_SLOTS:
		result[slot] = ""
	return result

static func get_item_data(item_id: String) -> Dictionary:
	if not ITEM_CATALOG.has(item_id):
		return {}
	return ITEM_CATALOG[item_id].duplicate(true)

static func get_bag_capacity(bag_id: String) -> int:
	match bag_id:
		"field_bag":
			return 20
		"large_field_bag":
			return 32
		_:
			return 0
