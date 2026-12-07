extends StaticBody3D

@export var max_health: int = 100
var health: int
@onready var label: Label3D = $TargetLabel

func _ready() -> void:
    health = max_health
    _refresh_label()

func take_damage(amount: int) -> void:
    health = maxi(health - amount, 0)
    _refresh_label()
    if health == 0:
        health = max_health
        _refresh_label()

func _refresh_label() -> void:
    if is_instance_valid(label):
        label.text = "TRAINING TARGET  |  %d HP" % health
