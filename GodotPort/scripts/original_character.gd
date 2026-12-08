extends Node3D
## Loads the original JU mannequin FBX and its matching source animation clips.
## A procedural fallback remains available if an FBX import is unavailable.

const CHARACTER_PATH := "res://assets/characters/ju_mannequin.fbx"
const ANIMATION_PATHS := {
    "idle": "res://assets/animations/rifle_idle.fbx",
    "run": "res://assets/animations/run_forward.fbx",
    "walk": "res://assets/animations/walk_forward.fbx",
}

var model: Node3D
var animation_player: AnimationPlayer
var active_state := ""

func _ready() -> void:
    _load_original_model()
    _load_original_animations()
    if model == null:
        _make_fallback_visual()

func _load_original_model() -> void:
    if not ResourceLoader.exists(CHARACTER_PATH):
        return
    var packed := load(CHARACTER_PATH) as PackedScene
    if packed == null:
        push_warning("Original JU mannequin FBX did not import as a PackedScene.")
        return
    model = packed.instantiate() as Node3D
    if model == null:
        push_warning("Original JU mannequin root is not Node3D.")
        return
    model.name = "OriginalJUMannequin"
    add_child(model)
    animation_player = _find_animation_player(model)
    if animation_player:
        animation_player.root_node = animation_player.get_path_to(model)

func _load_original_animations() -> void:
    if animation_player == null:
        return
    for state in ANIMATION_PATHS:
        var path: String = ANIMATION_PATHS[state]
        if not ResourceLoader.exists(path):
            continue
        var packed := load(path) as PackedScene
        if packed == null:
            continue
        var clip_root := packed.instantiate()
        var source_player := _find_animation_player(clip_root)
        if source_player:
            for library_name in source_player.get_animation_library_list():
                var source_library := source_player.get_animation_library(library_name)
                if source_library:
                    var target_name: String = "source_" + String(state) + "_" + String(library_name)
                    if animation_player.has_animation_library(target_name):
                        animation_player.remove_animation_library(target_name)
                    animation_player.add_animation_library(target_name, source_library.duplicate(true))
        clip_root.free()

func play_state(state: String) -> void:
    if animation_player == null or active_state == state:
        return
    var candidates := animation_player.get_animation_list()
    var chosen := ""
    for candidate in candidates:
        var lower := String(candidate).to_lower()
        if state == "idle" and ("idle" in lower or "rifle" in lower):
            chosen = String(candidate)
            break
        if state == "run" and ("run" in lower or "walk" in lower):
            chosen = String(candidate)
            break
    if chosen != "":
        animation_player.play(chosen)
        active_state = state

func _find_animation_player(root: Node) -> AnimationPlayer:
    if root is AnimationPlayer:
        return root
    for child in root.get_children():
        var found := _find_animation_player(child)
        if found:
            return found
    return null

func _make_fallback_visual() -> void:
    var mesh_instance := MeshInstance3D.new()
    var mesh := CapsuleMesh.new()
    mesh.radius = 0.38
    mesh.height = 1.75
    mesh_instance.mesh = mesh
    var material := StandardMaterial3D.new()
    material.albedo_color = Color(0.18, 0.42, 0.68)
    mesh_instance.material_override = material
    mesh_instance.position.y = 0.9
    add_child(mesh_instance)
