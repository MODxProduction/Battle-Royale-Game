extends CharacterBody3D

@export var move_speed: float = 5.5
@export var acceleration: float = 18.0
@export var jump_velocity: float = 4.5
@onready var camera_pivot: Node3D = $CameraPivot
@onready var joystick: Control = get_node_or_null("../HUD/MobileControls/Joystick")
var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")
var mobile_input := Vector2.ZERO

func _ready() -> void:
    if joystick and joystick.has_signal("value_changed"):
        joystick.value_changed.connect(_on_joystick_changed)

func _physics_process(delta: float) -> void:
    var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
    if input_dir == Vector2.ZERO:
        input_dir = mobile_input
    var direction := (camera_pivot.global_transform.basis.x * input_dir.x + -camera_pivot.global_transform.basis.z * input_dir.y)
    direction.y = 0.0
    direction = direction.normalized()
    velocity.x = move_toward(velocity.x, direction.x * move_speed, acceleration * delta)
    velocity.z = move_toward(velocity.z, direction.z * move_speed, acceleration * delta)
    if not is_on_floor():
        velocity.y -= gravity * delta
    elif Input.is_action_just_pressed("jump"):
        velocity.y = jump_velocity
    move_and_slide()

func _on_joystick_changed(value: Vector2) -> void:
    mobile_input = value
