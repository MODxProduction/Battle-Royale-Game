extends Control

var _look_touch_index: int = -1
var _mouse_looking := false
var _player: Node3D
var _pause_menu: Control

func _ready() -> void:
    _player = get_tree().get_first_node_in_group("player") as Node3D
    _pause_menu = get_node_or_null("../PauseOverlay") as Control

    var jump_button := get_node_or_null("JumpButton") as Button
    if jump_button:
        jump_button.button_down.connect(_jump_down)
        jump_button.button_up.connect(_jump_up)

    var fire_button := get_node_or_null("FireButton") as Button
    if fire_button:
        fire_button.pressed.connect(_fire_pressed)

    var reload_button := get_node_or_null("ReloadButton") as Button
    if reload_button:
        reload_button.pressed.connect(_reload_pressed)

    var pause_button := get_node_or_null("PauseButton") as Button
    if pause_button:
        pause_button.pressed.connect(_pause_pressed)

func _input(event: InputEvent) -> void:
    if event is InputEventScreenTouch:
        if event.pressed and _look_touch_index == -1 and _is_look_area(event.position):
            _look_touch_index = event.index
        elif not event.pressed and event.index == _look_touch_index:
            _look_touch_index = -1
    elif event is InputEventScreenDrag and event.index == _look_touch_index:
        _apply_look(event.relative)
    elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_RIGHT:
        _mouse_looking = event.pressed
    elif event is InputEventMouseMotion and _mouse_looking:
        _apply_look(event.relative)

func _is_look_area(point: Vector2) -> bool:
    var view_size := get_viewport_rect().size
    var in_lower_controls := point.y > view_size.y - 190.0
    var in_pause_corner := point.x > view_size.x - 150.0 and point.y < 100.0
    return point.x > view_size.x * 0.30 and not in_lower_controls and not in_pause_corner

func _apply_look(relative_motion: Vector2) -> void:
    if _player and _player.has_method("apply_camera_look"):
        _player.apply_camera_look(relative_motion)

func _jump_down() -> void:
    Input.action_press("jump")

func _jump_up() -> void:
    Input.action_release("jump")

func _fire_pressed() -> void:
    if _player and _player.has_method("shoot"):
        _player.shoot()

func _reload_pressed() -> void:
    if _player and _player.has_method("reload_weapon"):
        _player.reload_weapon()

func _pause_pressed() -> void:
    if _pause_menu and _pause_menu.has_method("pause_game"):
        _pause_menu.pause_game()
