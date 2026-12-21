extends Node2D
## Modular tile renderer. Regions are from the original irregular atlas, kept
## intact; normalization into a grid-based TileSet is a future art step.

const ATLAS = preload("res://assets/terrain_blue.png")
const FLOOR_Y = 568.0
const ROOM_WIDTH = 1900.0
const REGIONS = {
    "top": Rect2(246,85,214,120), "top2": Rect2(688,85,222,121),
    "top3": Rect2(916,85,220,121), "top4": Rect2(1143,85,223,121),
    "fill1": Rect2(240,283,201,198), "fill2": Rect2(474,283,197,198),
    "fill3": Rect2(705,283,196,198), "wallL": Rect2(23,267,119,229),
    "wallR": Rect2(996,267,110,227), "roof": Rect2(1140,298,223,154),
    "rock1": Rect2(10,975,209,130), "rock2": Rect2(242,980,205,122),
    "stal1": Rect2(735,935,131,180), "stal2": Rect2(944,935,171,182),
    "stal3": Rect2(1160,931,196,185)
}

func _ready() -> void:
    _solid(Vector2(ROOM_WIDTH/2, FLOOR_Y+75), Vector2(ROOM_WIDTH, 150))
    _solid(Vector2(25, 360), Vector2(110, 720))
    _solid(Vector2(ROOM_WIDTH-25, 360), Vector2(110, 720))

func _solid(center: Vector2, size: Vector2) -> void:
    var body := StaticBody2D.new()
    body.position = center
    var shape := RectangleShape2D.new()
    shape.size = size
    var collider := CollisionShape2D.new()
    collider.shape = shape
    body.add_child(collider)
    add_child(body)

func _tile(key: String, dest: Rect2, tint: Color = Color.WHITE) -> void:
    draw_texture_rect_region(ATLAS, dest, REGIONS[key], tint, false, true)

func _draw() -> void:
    draw_rect(Rect2(-100,0,ROOM_WIDTH+200,720), Color("#203951"))
    for i in range(13):
        var x := float(i)*166.0-20.0
        var top := 60.0 + sin(i*3.8)*50.0
        var pts := PackedVector2Array([Vector2(x-22,0), Vector2(x+170,0), Vector2(x+145,top+110), Vector2(x+95,top+170),Vector2(x+62,top+110),Vector2(x+35,top+210),Vector2(x+2,top+90)])
        draw_colored_polygon(pts, Color("#16283c"))
        _tile("fill%d" % (i%3+1), Rect2(x,top,165,490), Color(0.36,0.46,0.58,0.18))
        _tile("stal3", Rect2(x-20,410+sin(i)*35,160,188),Color(0.38,0.53,0.69,0.27))
        _tile("stal1" if i%2==0 else "stal2", Rect2(x+25,0,130,190),Color(0.38,0.48,0.60,0.35))
    for i in range(15):
        _tile("roof",Rect2(-130+i*143,-20,146,105))
        if i%3==1:
            _tile("stal1" if i%2==0 else "stal2",Rect2(-110+i*143,42,95,104))
    for i in range(13):
        var x := -12.0+i*156.0
        _tile("fill%d" % (i%3+1),Rect2(x,FLOOR_Y+62,169,162))
        _tile(["top","top2","top3","top4"][i%4],Rect2(x,FLOOR_Y-7,169,88))
    for i in range(8):
        _tile("rock1" if i%2==0 else "rock2",Rect2(143+i*241,FLOOR_Y-30,55,32))
    for i in range(5):
        _tile("wallL",Rect2(-16,50+i*123,73,127))
        _tile("wallR",Rect2(ROOM_WIDTH-57,50+i*123,73,127))
