extends Control

const MATCH_SCENE := "res://scenes/prototype_match.tscn"

func _ready() -> void:
    var start_button := get_node_or_null("Center/Content/StartButton") as Button
    var settings_button := get_node_or_null("Center/Content/SettingsButton") as Button
    if start_button:
        start_button.text = "PLAY PROTOTYPE"
        start_button.disabled = false
        start_button.pressed.connect(_start_game)
    if settings_button:
        settings_button.text = "SETTINGS (COMING SOON)"
        settings_button.disabled = true

func _start_game() -> void:
    get_tree().change_scene_to_file(MATCH_SCENE)
