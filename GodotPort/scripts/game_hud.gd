extends CanvasLayer

@onready var health_label: Label = $Stats/HealthLabel
@onready var ammo_label: Label = $Stats/AmmoLabel
@onready var status_label: Label = $Stats/StatusLabel
var player: Node

func _ready() -> void:
    player = get_tree().get_first_node_in_group("player")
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
    if player == null:
        return
    if player.is_knocked_out:
        status_label.text = "KNOCKED OUT  |  RESTART TO RETRY"
    elif player.is_reloading:
        status_label.text = "RELOADING..."
    elif player.magazine_ammo == 0 and player.reserve_ammo == 0:
        status_label.text = "OUT OF AMMO"
    elif player.magazine_ammo == 0:
        status_label.text = "RELOAD"
    else:
        status_label.text = "BOTS ALIVE: %d" % get_tree().get_nodes_in_group("bots").size()

func _on_health_changed(current: int, maximum: int) -> void:
    health_label.text = "HP  %d / %d" % [current, maximum]

func _on_ammo_changed(current: int, reserve: int, _capacity: int) -> void:
    ammo_label.text = "AMMO  %02d / %03d" % [current, reserve]

func _on_player_knocked_out() -> void:
    status_label.text = "KNOCKED OUT  |  RESTART TO RETRY"
