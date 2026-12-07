extends Control

func _ready() -> void:
    var start_button := get_node_or_null("Center/Content/StartButton") as Button
    var settings_button := get_node_or_null("Center/Content/SettingsButton") as Button

    if start_button:
        start_button.disabled = true
    if settings_button:
        settings_button.disabled = true
