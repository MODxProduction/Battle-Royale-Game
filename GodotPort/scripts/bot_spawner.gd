extends Node3D
const BOT_SCENE := preload("res://scenes/bot.tscn")
@export var spawn_radius_min: float = 12.0
@export var spawn_radius_max: float = 26.0

func _ready() -> void:
    call_deferred("_spawn_bots")

func _spawn_bots() -> void:
    var player := get_tree().get_first_node_in_group("player") as Node3D
    if player == null:
        push_warning("BotSpawner: player not found.")
        return
    var count := clampi(GameSession.bot_count, 0, 24)
    for index in range(count):
        var bot := BOT_SCENE.instantiate() as CharacterBody3D
        if bot == null:
            continue
        var angle := TAU * float(index) / maxf(float(count), 1.0) + randf_range(-0.2, 0.2)
        var radius := randf_range(spawn_radius_min, spawn_radius_max)
        bot.position = Vector3(
            player.position.x + cos(angle) * radius,
            player.position.y,
            player.position.z + sin(angle) * radius
        )
        add_child(bot)
