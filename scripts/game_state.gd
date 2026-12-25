extends Node
class_name GameState

const SAVE_VERSION: int = 1

var character_name: String = "Новый шиноби"
var level: int = 1
var xp: int = 0
var skill_points: int = 0
var ryo: int = 0
var hp: int = 100
var max_hp: int = 100
var chakra: int = 50
var max_chakra: int = 50

var attributes: Dictionary = {
	"strength": 1,
	"agility": 1,
	"endurance": 1,
	"intellect": 1,
	"chakra_control": 1
}

var equipment: Dictionary = {
	"main_weapon": "",
	"head": "",
	"body": "",
	"hands": "",
	"legs": "",
	"footwear": "",
	"forehead_protector": "",
	"accessory_1": "",
	"accessory_2": "",
	"bag": ""
}

var cosmetic_overrides: Dictionary = {}
var bag_attachments: Dictionary = {}
var inventory: Array[Dictionary] = []
var bag_contents: Dictionary = {}
var storage_contents: Array[Dictionary] = []
var battle_log: Array[String] = []

func add_battle_log(message: String) -> void:
	battle_log.append(message)
	while battle_log.size() > 100:
		battle_log.pop_front()

func to_save_data() -> Dictionary:
	return {
		"version": SAVE_VERSION,
		"character_name": character_name,
		"level": level,
		"xp": xp,
		"skill_points": skill_points,
		"ryo": ryo,
		"hp": hp,
		"max_hp": max_hp,
		"chakra": chakra,
		"max_chakra": max_chakra,
		"attributes": attributes.duplicate(true),
		"equipment": equipment.duplicate(true),
		"cosmetic_overrides": cosmetic_overrides.duplicate(true),
		"bag_attachments": bag_attachments.duplicate(true),
		"inventory": inventory.duplicate(true),
		"bag_contents": bag_contents.duplicate(true),
		"storage_contents": storage_contents.duplicate(true)
	}

func load_save_data(data: Dictionary) -> void:
	character_name = str(data.get("character_name", character_name))
	level = maxi(1, int(data.get("level", level)))
	xp = maxi(0, int(data.get("xp", xp)))
	skill_points = maxi(0, int(data.get("skill_points", skill_points)))
	ryo = maxi(0, int(data.get("ryo", ryo)))
	hp = maxi(0, int(data.get("hp", hp)))
	max_hp = maxi(1, int(data.get("max_hp", max_hp)))
	chakra = maxi(0, int(data.get("chakra", chakra)))
	max_chakra = maxi(1, int(data.get("max_chakra", max_chakra)))
	if data.get("attributes") is Dictionary:
		attributes = data["attributes"].duplicate(true)
	if data.get("equipment") is Dictionary:
		equipment = data["equipment"].duplicate(true)
	if data.get("cosmetic_overrides") is Dictionary:
		cosmetic_overrides = data["cosmetic_overrides"].duplicate(true)
	if data.get("bag_attachments") is Dictionary:
		bag_attachments = data["bag_attachments"].duplicate(true)
	if data.get("inventory") is Array:
		inventory.assign(data["inventory"])
	if data.get("bag_contents") is Dictionary:
		bag_contents = data["bag_contents"].duplicate(true)
	if data.get("storage_contents") is Array:
		storage_contents.assign(data["storage_contents"])
