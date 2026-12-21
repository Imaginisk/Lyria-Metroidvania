extends "res://scripts/test_room.gd"
## First playable cell prototype. Reuses the existing floor, camera and locomotion.
const PRISON = preload("res://assets/tilesets/drow_prison.png")

func _ready() -> void:
    super._ready()
    _set_demo(false)
    var decorations := Node2D.new()
    decorations.name = "CellDecoration"
    add_child(decorations)
    move_child(decorations, 1)
    # Separate atlas regions: open gate, bars, bedroll, wall lantern and bucket.
    _prop(decorations, Rect2i(8, 10, 236, 264), Rect2(92, 352, 180, 207), Color(0.60, 0.66, 0.78, 1))
    _prop(decorations, Rect2i(259, 14, 191, 255), Rect2(272, 352, 151, 207), Color(0.60, 0.66, 0.78, 1))
    _prop(decorations, Rect2i(938, 9, 193, 269), Rect2(417, 290, 187, 270))
    _prop(decorations, Rect2i(5, 1034, 241, 99), Rect2(104, 518, 120, 45))
    _prop(decorations, Rect2i(753, 979, 165, 159), Rect2(340, 515, 46, 48))
    _prop(decorations, Rect2i(1202, 973, 113, 167), Rect2(315, 255, 48, 72))
    _prop(decorations, Rect2i(505, 315, 246, 191), Rect2(255, 392, 75, 58), Color(0.75, 0.80, 0.92, 1))

func _prop(parent: Node2D, region: Rect2i, target: Rect2, tint := Color.WHITE) -> void:
    var atlas := AtlasTexture.new()
    atlas.atlas = PRISON
    atlas.region = Rect2(region)
    atlas.filter_clip = true
    var sprite := Sprite2D.new()
    sprite.texture = atlas
    sprite.centered = false
    sprite.position = target.position
    sprite.scale = target.size / Vector2(region.size)
    sprite.modulate = tint
    parent.add_child(sprite)
