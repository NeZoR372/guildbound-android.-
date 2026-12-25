extends Control

const GameStateScript = preload("res://scripts/game_state.gd")

var game_state: GameState
var status_label: Label
var log_label: RichTextLabel

func _ready() -> void:
	game_state = GameStateScript.new()
	_build_interface()

func _build_interface() -> void:
	var background := ColorRect.new()
	background.color = Color("#171a22")
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(background)

	var margin := MarginContainer.new()
	margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	margin.add_theme_constant_override("margin_left", 24)
	margin.add_theme_constant_override("margin_top", 20)
	margin.add_theme_constant_override("margin_right", 24)
	margin.add_theme_constant_override("margin_bottom", 20)
	add_child(margin)

	var root := VBoxContainer.new()
	root.add_theme_constant_override("separation", 14)
	margin.add_child(root)

	var title := Label.new()
	title.text = "NARUTO IDLE RPG"
	title.add_theme_font_size_override("font_size", 28)
	root.add_child(title)

	status_label = Label.new()
	root.add_child(status_label)

	var arena := PanelContainer.new()
	arena.size_flags_vertical = Control.SIZE_EXPAND_FILL
	root.add_child(arena)

	var arena_text := Label.new()
	arena_text.text = "АРЕНА\n\nПерсонаж и противник появятся здесь"
	arena_text.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	arena_text.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	arena_text.size_flags_vertical = Control.SIZE_EXPAND_FILL
	arena.add_child(arena_text)

	var actions := HBoxContainer.new()
	root.add_child(actions)

	var start_button := Button.new()
	start_button.text = "Начать путь"
	start_button.pressed.connect(_on_start_pressed)
	actions.add_child(start_button)

	var character_button := Button.new()
	character_button.text = "Персонаж"
	character_button.pressed.connect(_on_character_pressed)
	actions.add_child(character_button)

	var inventory_button := Button.new()
	inventory_button.text = "Инвентарь"
	inventory_button.pressed.connect(_on_inventory_pressed)
	actions.add_child(inventory_button)

	log_label = RichTextLabel.new()
	log_label.custom_minimum_size.y = 110
	log_label.text = "Журнал событий будет отображаться здесь."
	root.add_child(log_label)

	_refresh_status()

func _refresh_status() -> void:
	status_label.text = "%s  |  Уровень %d  |  HP %d/%d  |  Чакра %d/%d  |  Рё %d" % [
		game_state.character_name,
		game_state.level,
		game_state.hp,
		game_state.max_hp,
		game_state.chakra,
		game_state.max_chakra,
		game_state.ryo
	]

func _on_start_pressed() -> void:
	game_state.add_battle_log("Путь начат. Система AFK-прогрессии будет подключена следующим этапом.")
	_refresh_log()

func _on_character_pressed() -> void:
	game_state.add_battle_log("Экран персонажа находится в разработке.")
	_refresh_log()

func _on_inventory_pressed() -> void:
	game_state.add_battle_log("Инвентарь находится в разработке.")
	_refresh_log()

func _refresh_log() -> void:
	log_label.clear()
	for entry in game_state.battle_log:
		log_label.append_text(entry + "\n")
