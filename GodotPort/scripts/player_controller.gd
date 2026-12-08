extends CharacterBody3D

signal health_changed(current: int, maximum: int)
signal ammo_changed(current: int, reserve: int, magazine_size: int)
signal player_knocked_out

@export var move_speed: float = 5.5
@export var acceleration: float = 18.0
@export var jump_velocity: float = 4.5
@export var look_sensitivity: float = 0.0035
@export var maximum_health: int = 100
@export var magazine_size: int = 30
@export var starting_reserve_ammo: int = 120
@export var reload_duration: float = 1.35
@export var fire_interval: float = 0.14
@export var shot_damage: int = 25
@onready var character_visual: Node3D = $CharacterVisual
@onready var camera_pivot: Node3D = $CameraPivot
@onready var camera: Camera3D = $CameraPivot/SpringArm3D/Camera3D
@onready var joystick: Control = get_node_or_null("../HUD/MobileControls/Joystick")

var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")
var mobile_input := Vector2.ZERO
var current_health: int
var magazine_ammo: int
var reserve_ammo: int
var _fire_cooldown := 0.0
var _reload_time_left := 0.0
var is_reloading := false
var is_knocked_out := false

func _ready() -> void:
    add_to_group("player")
    var body_mesh := get_node_or_null("BodyMesh") as MeshInstance3D
    if body_mesh:
        body_mesh.visible = false
    current_health = maximum_health
    match String(GameSession.selected_weapon):
        "Benelli M4":
            magazine_size = 8
            starting_reserve_ammo = 40
            shot_damage = 52
            fire_interval = 0.72
        "Sniper M82":
            magazine_size = 5
            starting_reserve_ammo = 25
            shot_damage = 95
            fire_interval = 1.15
        _:
            magazine_size = 30
            starting_reserve_ammo = 120
            shot_damage = 25
            fire_interval = 0.14
    magazine_ammo = magazine_size
    reserve_ammo = starting_reserve_ammo
    if joystick and joystick.has_signal("value_changed"):
        joystick.value_changed.connect(_on_joystick_changed)
    health_changed.emit(current_health, maximum_health)
    ammo_changed.emit(magazine_ammo, reserve_ammo, magazine_size)

func _process(delta: float) -> void:
    _fire_cooldown = maxf(_fire_cooldown - delta, 0.0)
    if is_reloading:
        _reload_time_left -= delta
        if _reload_time_left <= 0.0:
            _finish_reload()

func _physics_process(delta: float) -> void:
    if is_knocked_out:
        velocity = Vector3.ZERO
        return

    var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
    if input_dir == Vector2.ZERO:
        input_dir = mobile_input

    var direction := camera_pivot.global_transform.basis.x * input_dir.x + camera_pivot.global_transform.basis.z * input_dir.y
    direction.y = 0.0
    direction = direction.normalized()
    velocity.x = move_toward(velocity.x, direction.x * move_speed, acceleration * delta)
    velocity.z = move_toward(velocity.z, direction.z * move_speed, acceleration * delta)

    if not is_on_floor():
        velocity.y -= gravity * delta
    elif Input.is_action_just_pressed("jump"):
        velocity.y = jump_velocity

    if Input.is_action_just_pressed("reload"):
        reload_weapon()

    move_and_slide()
    if character_visual and character_visual.has_method("play_state"):
        character_visual.play_state("run" if direction.length_squared() > 0.01 else "idle")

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
    if is_knocked_out or is_reloading or _fire_cooldown > 0.0:
        return
    if magazine_ammo <= 0:
        reload_weapon()
        return

    magazine_ammo -= 1
    _fire_cooldown = fire_interval
    ammo_changed.emit(magazine_ammo, reserve_ammo, magazine_size)

    var origin := camera.global_position
    var direction := -camera.global_transform.basis.z
    var query := PhysicsRayQueryParameters3D.create(origin, origin + direction * 100.0)
    query.exclude = [get_rid()]
    var hit := get_world_3d().direct_space_state.intersect_ray(query)
    if not hit.is_empty():
        var target: Object = hit.get("collider")
        if target and target.has_method("take_damage"):
            target.take_damage(shot_damage)

func reload_weapon() -> void:
    if is_knocked_out or is_reloading or magazine_ammo >= magazine_size or reserve_ammo <= 0:
        return
    is_reloading = true
    _reload_time_left = reload_duration

func _finish_reload() -> void:
    var needed := magazine_size - magazine_ammo
    var loaded := mini(needed, reserve_ammo)
    magazine_ammo += loaded
    reserve_ammo -= loaded
    is_reloading = false
    _reload_time_left = 0.0
    ammo_changed.emit(magazine_ammo, reserve_ammo, magazine_size)

func take_damage(amount: int) -> void:
    if is_knocked_out or amount <= 0:
        return
    current_health = maxi(current_health - amount, 0)
    health_changed.emit(current_health, maximum_health)
    if current_health == 0:
        is_knocked_out = true
        player_knocked_out.emit()

func respawn() -> void:
    current_health = maximum_health
    is_knocked_out = false
    health_changed.emit(current_health, maximum_health)
