extends Control
var bot_count := 8
var difficulty := "NORMAL"
var weapon := "UMP5"
var weapon_label: Label
var count_label: Label
var difficulty_label: Label

func _ready() -> void:
    set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    var background := ColorRect.new()
    background.color = Color(0.025, 0.035, 0.055, 1)
    background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    add_child(background)
    var center := CenterContainer.new()
    center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    add_child(center)
    var panel := PanelContainer.new()
    panel.custom_minimum_size = Vector2(420, 500)
    center.add_child(panel)
    var layout := VBoxContainer.new()
    layout.add_theme_constant_override("separation", 16)
    panel.add_child(layout)
    var title := Label.new()
    title.text = "MATCH LOBBY"
    title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    title.add_theme_font_size_override("font_size", 34)
    layout.add_child(title)
    var subtitle := Label.new()
    subtitle.text = "Configure your offline training match"
    subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    layout.add_child(subtitle)
    layout.add_child(HSeparator.new())
    _add_center_label(layout, "AI OPPONENTS")
    count_label = _add_center_label(layout, str(bot_count) + " BOTS")
    var count_row := HBoxContainer.new()
    layout.add_child(count_row)
    _add_button(count_row, "− 4", _change_count.bind(-4))
    _add_button(count_row, "+ 4", _change_count.bind(4))
    layout.add_child(HSeparator.new())
    _add_center_label(layout, "BOT DIFFICULTY")
    difficulty_label = _add_center_label(layout, difficulty)
    var diff_row := HBoxContainer.new()
    layout.add_child(diff_row)
    _add_button(diff_row, "EASY", _set_difficulty.bind("EASY"))
    _add_button(diff_row, "NORMAL", _set_difficulty.bind("NORMAL"))
    _add_button(diff_row, "HARD", _set_difficulty.bind("HARD"))
    layout.add_child(HSeparator.new())
    weapon_label = Label.new()
    weapon_label.text = "STARTING WEAPON  •  " + weapon
    weapon_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    layout.add_child(weapon_label)
    var weapon_row := HBoxContainer.new()
    layout.add_child(weapon_row)
    _add_button(weapon_row, "UMP5", _set_weapon.bind("UMP5"))
    _add_button(weapon_row, "SHOTGUN", _set_weapon.bind("Benelli M4"))
    _add_button(weapon_row, "SNIPER", _set_weapon.bind("Sniper M82"))
    var start := Button.new()
    start.text = "DEPLOY TO MATCH"
    start.custom_minimum_size = Vector2(0, 54)
    start.pressed.connect(_start_match)
    layout.add_child(start)
    var back := Button.new()
    back.text = "BACK TO MAIN MENU"
    back.pressed.connect(func(): get_tree().change_scene_to_file("res://scenes/main_menu.tscn"))
    layout.add_child(back)
    var note := Label.new()
    note.text = "Offline AI test match • Multiplayer is not enabled yet"
    note.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    layout.add_child(note)

func _add_center_label(parent: VBoxContainer, value: String) -> Label:
    var label := Label.new()
    label.text = value
    label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    parent.add_child(label)
    return label

func _add_button(parent: HBoxContainer, value: String, callback: Callable) -> void:
    var button := Button.new()
    button.text = value
    button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    button.custom_minimum_size.y = 42
    button.pressed.connect(callback)
    parent.add_child(button)

func _change_count(delta: int) -> void:
    bot_count = clampi(bot_count + delta, 0, 24)
    count_label.text = str(bot_count) + " BOTS"

func _set_difficulty(value: String) -> void:
    difficulty = value
    difficulty_label.text = value

func _set_weapon(value: String) -> void:
    weapon = value
    weapon_label.text = "STARTING WEAPON  •  " + weapon

func _start_match() -> void:
    GameSession.bot_count = bot_count
    GameSession.bot_difficulty = difficulty
    GameSession.selected_weapon = weapon
    get_tree().change_scene_to_file("res://scenes/prototype_match.tscn")
