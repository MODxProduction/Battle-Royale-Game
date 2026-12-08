extends CanvasLayer

@onready var health_label: Label = $Stats/HealthLabel
@onready var ammo_label: Label = $Stats/AmmoLabel
@onready var status_label: Label = $Stats/StatusLabel

func _ready() -> void:
    var player := get_tree().get_first_node_in_group("player")
    if player == null:
        status_label.text = "PLAYER NOT FOUND"
        return
    if player.has_signal("health_changed"):
        player.health_changed.connect(_on_health_changed)
    if player.has_signal("ammo_changed"):
        player.ammo_changed.connect(_on_ammo_changed)
    if player.has_signal("player_knocked_out"):
        player.player_knocked_out.connect(_on_player_knocked_out)
    _on_health_changed(player.current_health, player.maximum_health)
    _on_ammo_changed(player.magazine_ammo, player.reserve_ammo, player.magazine_size)

func _process(_delta: float) -> void:
    if status_label.text.begins_with("KNOCKED OUT") or status_label.text == "OUT OF AMMO" or status_label.text == "RELOAD":
        return
    status_label.text = "BOTS ALIVE: %d" % get_tree().get_nodes_in_group("bots").size()

func _on_health_changed(current: int, maximum: int) -> void:
    health_label.text = "HP  %d / %d" % [current, maximum]

func _on_ammo_changed(current: int, reserve: int, capacity: int) -> void:
    ammo_label.text = "AMMO  %02d / %03d" % [current, reserve]
    if current == 0 and reserve == 0:
        status_label.text = "OUT OF AMMO"
    elif current == 0:
        status_label.text = "RELOAD"
    else:
        status_label.text = "LAST STAND  |  TEST RANGE"

func _on_player_knocked_out() -> void:
    status_label.text = "KNOCKED OUT  |  RESTART TO RETRY"
