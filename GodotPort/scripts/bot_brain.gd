extends CharacterBody3D
signal eliminated(bot: Node)

@export var maximum_health: int = 100
@export var move_speed: float = 3.8
@export var detection_range: float = 42.0
@export var fire_range: float = 24.0
@export var damage_per_shot: int = 8
@export var fire_interval: float = 1.0
@export var accuracy: float = 0.68

var health := 100
var target: Node3D
var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")
var fire_timer := 0.0
var strafe_sign := 1.0
var visual: Node3D

func _ready() -> void:
    add_to_group("bots")
    health = maximum_health
    target = get_tree().get_first_node_in_group("player") as Node3D
    visual = get_node_or_null("CharacterVisual")
    var difficulty := String(GameSession.bot_difficulty)
    if difficulty == "EASY":
        move_speed = 2.8
        fire_interval = 1.55
        accuracy = 0.48
    elif difficulty == "HARD":
        move_speed = 4.8
        fire_interval = 0.72
        accuracy = 0.84
    strafe_sign = -1.0 if get_instance_id() % 2 == 0 else 1.0

func _physics_process(delta: float) -> void:
    if not is_instance_valid(target):
        target = get_tree().get_first_node_in_group("player") as Node3D
    fire_timer = maxf(fire_timer - delta, 0.0)
    if not is_on_floor():
        velocity.y -= gravity * delta
    if not is_instance_valid(target):
        velocity.x = move_toward(velocity.x, 0.0, 10.0 * delta)
        velocity.z = move_toward(velocity.z, 0.0, 10.0 * delta)
        move_and_slide()
        return
    var offset := target.global_position - global_position
    var distance := offset.length()
    var flat_direction := Vector3(offset.x, 0.0, offset.z).normalized()
    if distance > detection_range:
        velocity.x = move_toward(velocity.x, 0.0, 10.0 * delta)
        velocity.z = move_toward(velocity.z, 0.0, 10.0 * delta)
        _play_state("idle")
    elif distance > fire_range * 0.72:
        velocity.x = flat_direction.x * move_speed
        velocity.z = flat_direction.z * move_speed
        _play_state("run")
    else:
        var strafe := Vector3(-flat_direction.z, 0.0, flat_direction.x) * strafe_sign
        velocity.x = strafe.x * move_speed * 0.45
        velocity.z = strafe.z * move_speed * 0.45
        _play_state("idle")
        if fire_timer <= 0.0:
            _fire_at_target(distance)
            fire_timer = fire_interval
    if flat_direction.length_squared() > 0.01:
        look_at(global_position + flat_direction, Vector3.UP)
    move_and_slide()

func _play_state(state: String) -> void:
    if visual and visual.has_method("play_state"):
        visual.play_state(state)

func _fire_at_target(distance: float) -> void:
    var origin := global_position + Vector3.UP * 1.25
    var aim := target.global_position + Vector3.UP * 1.0
    var direction := (aim - origin).normalized()
    if randf() > accuracy:
        direction = (direction + Vector3(randf_range(-0.12, 0.12), randf_range(-0.06, 0.06), randf_range(-0.12, 0.12))).normalized()
    var query := PhysicsRayQueryParameters3D.create(origin, origin + direction * minf(fire_range, distance + 2.0))
    query.exclude = [get_rid()]
    var hit := get_world_3d().direct_space_state.intersect_ray(query)
    if not hit.is_empty():
        var collider: Object = hit.get("collider")
        if collider == target and target.has_method("take_damage"):
            target.take_damage(damage_per_shot)

func take_damage(amount: int) -> void:
    if amount <= 0 or health <= 0:
        return
    health = maxi(health - amount, 0)
    if health == 0:
        eliminated.emit(self)
        queue_free()
