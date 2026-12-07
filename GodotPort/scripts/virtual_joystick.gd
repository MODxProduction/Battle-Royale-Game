extends Control

signal value_changed(value: Vector2)

@export var radius: float = 68.0
@export var knob_radius: float = 27.0
var _touch_index: int = -1
var _value := Vector2.ZERO
var _active := false

func _ready() -> void:
    custom_minimum_size = Vector2(160, 160)
    mouse_filter = Control.MOUSE_FILTER_STOP
    queue_redraw()

func _gui_input(event: InputEvent) -> void:
    if event is InputEventScreenTouch:
        if event.pressed and _touch_index == -1 and _inside(event.position):
            _touch_index = event.index
            _active = true
            _update_value(event.position)
            accept_event()
        elif not event.pressed and event.index == _touch_index:
            _release()
            accept_event()
    elif event is InputEventScreenDrag and event.index == _touch_index:
        _update_value(event.position)
        accept_event()
    elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
        if event.pressed and _inside(event.position):
            _active = true
            _update_value(event.position)
            accept_event()
        elif not event.pressed and _active:
            _release()
            accept_event()
    elif event is InputEventMouseMotion and _active and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
        _update_value(event.position)
        accept_event()

func _inside(point: Vector2) -> bool:
    return point.distance_to(size * 0.5) <= radius * 1.35

func _update_value(point: Vector2) -> void:
    var offset := point - size * 0.5
    _value = (offset / radius).limit_length(1.0)
    value_changed.emit(_value)
    queue_redraw()

func _release() -> void:
    _touch_index = -1
    _active = false
    _value = Vector2.ZERO
    value_changed.emit(Vector2.ZERO)
    queue_redraw()

func _draw() -> void:
    var center := size * 0.5
    draw_circle(center, radius, Color(0.05, 0.07, 0.1, 0.48))
    draw_arc(center, radius, 0.0, TAU, 48, Color(0.72, 0.82, 0.95, 0.55), 3.0)
    draw_circle(center + _value * radius, knob_radius, Color(0.72, 0.84, 1.0, 0.82))
