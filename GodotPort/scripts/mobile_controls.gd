extends Control

func _ready() -> void:
    var jump_button := get_node_or_null("JumpButton") as Button
    if jump_button:
        jump_button.button_down.connect(_jump_down)
        jump_button.button_up.connect(_jump_up)

func _jump_down() -> void:
    Input.action_press("jump")

func _jump_up() -> void:
    Input.action_release("jump")
