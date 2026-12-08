extends Node3D
@export_enum("UMP5", "Benelli M4", "Sniper M82") var weapon_type: String = "UMP5"

const WEAPON_PATHS := {
    "UMP5": "res://assets/weapons/ump5.fbx",
    "Benelli M4": "res://assets/weapons/benelli_m4.fbx",
    "Sniper M82": "res://assets/weapons/sniper_m82.fbx",
}

func _ready() -> void:
    var selected := String(GameSession.selected_weapon)
    var path: String = WEAPON_PATHS.get(selected, WEAPON_PATHS.get(weapon_type, WEAPON_PATHS["UMP5"]))
    if not ResourceLoader.exists(path):
        return
    var packed := load(path) as PackedScene
    if packed == null:
        return
    var weapon := packed.instantiate() as Node3D
    if weapon == null:
        return
    weapon.name = "OriginalWeapon_" + weapon_type.replace(" ", "")
    weapon.scale = Vector3.ONE * 0.35
    weapon.position = Vector3(0.28, 1.05, -0.32)
    weapon.rotation_degrees = Vector3(0, 90, 0)
    add_child(weapon)
