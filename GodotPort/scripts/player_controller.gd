extends CharacterBody3D

@export var move_speed: float = 5.5
@export var acceleration: float = 18.0
@export var jump_velocity: float = 4.5
@export var look_sensitivity: float = 0.0035
@onready var camera_pivot: Node3D = $CameraPivot
@onready var camera: Camera3D = $CameraPivot/SpringArm3D/Camera3D
@onready var joystick: Control = get_node_or_null("../HUD/MobileControls/Joystick")

var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")
var mobile_input := Vector2.ZERO

func _ready() -> void:
    add_to_group("player")
    if joystick and joystick.has_signal("value_changed"):
        joystick.value_changed.connect(_on_joystick_changed)

func _physics_process(delta: float) -> void:
    var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
    if input_dir == Vector2.ZERO:
        input_dir = mobile_input
    var direction := camera_pivot.global_transform.basis.x * input_dir.x + -camera_pivot.global_transform.basis.z * input_dir.y
    direction.y = 0.0
    direction = direction.normalized()
    velocity.x = move_toward(velocity.x, direction.x * move_speed, acceleration * delta)
    velocity.z = move_toward(velocity.z, direction.z * move_speed, acceleration * delta)

    if not is_on_floor():
        velocity.y -= gravity * delta
    elif Input.is_action_just_pressed("jump"):
        velocity.y = jump_velocity

    move_and_slide()

func _unhandled_input(event: InputEvent) -> void:
    var is_key_repeat := event is InputEventKey and (event as InputEventKey).echo
    if event.is_action_pressed("fire") and not is_key_repeat:
        shoot()

func _on_joystick_changed(value: Vector2) -> void:
    mobile_input = value

func apply_camera_look(relative_motion: Vector2) -> void:
    rotate_y(-relative_motion.x * look_sensitivity)
    camera_pivot.rotation.x = clampf(
        camera_pivot.rotation.x - relative_motion.y * look_sensitivity,
        deg_to_rad(-65.0),
        deg_to_rad(35.0)
    )

func shoot() -> void:
    var origin := camera.global_position
    var direction := -camera.global_transform.basis.z
    var query := PhysicsRayQueryParameters3D.create(origin, origin + direction * 100.0)
    query.exclude = [get_rid()]
    var hit := get_world_3d().direct_space_state.intersect_ray(query)
    if not hit.is_empty():
        var target: Object = hit.get("collider")
        if target and target.has_method("take_damage"):
            target.take_damage(25)
