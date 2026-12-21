extends RefCounted

static func place(parent, sheet, rect, x, y, width, tint=Color.WHITE):
    var sprite := Sprite2D.new()
    var tex := AtlasTexture.new()
    tex.atlas = load("res://assets/"+sheet+".png")
    tex.region = Rect2(rect[0],rect[1],rect[2],rect[3])
    tex.filter_clip = true
    sprite.texture = tex
    sprite.scale = Vector2.ONE * width / rect[2]
    sprite.position = Vector2(x,y-rect[3]*sprite.scale.y/2)
    sprite.modulate = tint
    parent.add_child(sprite)
    return sprite
