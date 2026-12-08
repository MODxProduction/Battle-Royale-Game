extends Control

const MAIN_MENU_SCENE := "res://scenes/main_menu.tscn"

@onready var resume_button: Button = $Center/Panel/Content/ResumeButton
@onready var menu_button: Button = $Center/Panel/Content/MenuButton

func _ready() -> void:
    process_mode = Node.PROCESS_MODE_ALWAYS
    resume_button.pressed.connect(resume_game)
    menu_button.pressed.connect(return_to_menu)

func _unhandled_input(event: InputEvent) -> void:
    if event.is_action_pressed("ui_cancel"):
        if get_tree().paused:
            resume_game()
        else:
            pause_game()
        get_viewport().set_input_as_handled()

func pause_game() -> void:
    visible = true
    get_tree().paused = true

func resume_game() -> void:
    get_tree().paused = false
    visible = false

func return_to_menu() -> void:
    get_tree().paused = false
    visible = false
    get_tree().change_scene_to_file(MAIN_MENU_SCENE)
