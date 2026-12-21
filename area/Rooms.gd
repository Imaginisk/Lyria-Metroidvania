extends Node2D

const STONE = preload("res://assets/tilesets/drow_architecture.png")
const UNIT = 96
var tiles := TileSet.new()

func _ready():
    tiles.tile_size = Vector2i(216,104)
    tiles.add_physics_layer()
    var atlas := TileSetAtlasSource.new()
    atlas.texture = STONE
    atlas.texture_region_size = tiles.tile_size
    atlas.margins = Vector2i(697,88)
    atlas.separation = Vector2i(7,0)
    tiles.add_source(atlas,0)
    for i in 3:
        var cell := Vector2i(i,0)
        atlas.create_tile(cell)
        var tile := atlas.get_tile_data(cell,0)
        tile.add_collision_polygon(0)
        tile.set_collision_polygon_points(0,0,PackedVector2Array([
            Vector2(-108,-52),Vector2(108,-52),Vector2(108,-22),Vector2(-108,-22)]))
        tile.set_collision_polygon_one_way(0,0,true)
    span(-8,-1,-10)
    span(1,8,-10)
    span(-21,-1,0)
    span(1,21,0)
    span(-21,21,4)
    span(-21,-11,-4)
    span(11,21,-4)
    for side in [-1,1]:
        for i in range(1,4):
            span((8+i)*side-1,(8+i)*side+1,-i)
        wall(side*21*96,0,1700)
        wall(side*8*96,-1120,410)
    foundations()
    decorate()

func span(a,b,y):
    # 96 world units per column. Keep the top of each row at its exact elevation.
    var layer := TileMapLayer.new()
    layer.tile_set = tiles
    layer.scale = Vector2.ONE * (96.0/216)
    layer.position.y = y*UNIT
    add_child(layer)
    for x in range(a,b):
        layer.set_cell(Vector2i(x,0),0,Vector2i(posmod(x,3),0))

func wall(x,y,h):
    var body := StaticBody2D.new()
    var collider := CollisionShape2D.new()
    collider.shape = RectangleShape2D.new()
    collider.shape.size = Vector2(32,h)
    body.position = Vector2(x,y)
    body.add_child(collider)
    add_child(body)

func decorate():
    for y in [-960,0,384,-384]:
        var extent = 3 if y==-960 else 8
        for i in range(-extent,extent):
            var x = i*248+124
            if (y==-384 and abs(x)<1160) or abs(x)<170:
                continue
            prop(ARCH,[21,695,222,229],x,y,252,Color("7789b6"))
            if y==-960:
                prop(JAIL,[9,16,229,251] if x==-620 else [260,43,186,226],x,y,220)
            if i%2==0:
                prop(JAIL,[1202,973,113,167],x+85,y-160,44)
    prop(JAIL,[5,1034,241,99],-610,-960,144)
    prop(JAIL,[938,9,193,269],-434,-960,175)
    for side in [-1,1]:
        for j in 4:
            prop(JAIL,[980,796,123,157],side*1632,384-j*96,92)
        for j in 8:
            prop(LIFT,[414,413,47,260],side*78,-235*j,44)
        prop(LIFT,[33,717,201,251],side*78,-1810,75)
        for j in 10:
            prop(LIFT,[746,409,89,268],side*108,-187*j,64,Color("8294ae"))
        for j in 3:
            var stair = prop(ARCH,[1141,529,220,166],side*(818+j*96),-96*j,134,Color("8694bd"))
            stair.flip_h = side<0
        for j in 2:
            prop("terrain_blue",[735,935,131,180],side*(570+j*800),-235,118,Color("617499"))
    prop(ARCH,[21,695,222,229],0,-1740,287)
    prop(JAIL,[938,9,193,269],0,-1740,205)
    for x in [1240,1510,1780]:
        prop(MAGIC,[785,267,240,226],x,-505,162)
        prop(MAGIC,[1052,352,198,126],x,-384,103)
        prop(JAIL,[5,1034,241,99],x-45,-384,138)
    prop(FOOD,[548,43,231,275],1810,0,185)
    prop(FOOD,[14,367,324,181],1490,0,175)
    prop(FOOD,[543,357,242,189],1930,0,108)
    for x in [1200,1460,1850]:
        prop(POST,[25,9,259,274],x,384,146)
    prop(POST,[10,534,298,219],1350,384,140)
    for x in [-1910,-1750,-1290]:
        prop(POST,[817,39,260,244],x,-384,134)
        prop(FOOD,[494,803,220,192],x,-384,94)
        prop(FOOD,[755,805,243,192],x,0,120)
    prop(POST,[1048,799,212,185],-1500,-384,121)
    for x in [-1300,-670,690]:
        prop(MAGIC,[1324,25,176,228],x,-106,105)

const Art = preload("res://area/Art.gd")
const ARCH = "tilesets/drow_architecture"
const JAIL = "tilesets/drow_prison"
const POST = "props/guard_post"
const FOOD = "props/kitchen"
const MAGIC = "props/textiles_and_magic"
const LIFT = "props/elevator"

func prop(sheet,rect,x,y,w,tint=Color.WHITE):
    var s = Art.place(self,sheet,rect,x,y,w,tint)
    s.z_index = -2
    return s

func foundations():
    for section in [[-8,-1,-960],[1,8,-960],[-21,-11,-384],[11,21,-384],[-21,-1,0],[1,21,0],[-21,21,384]]:
        var y = section[2]
        for i in range(section[0],section[1]):
            var x = 96*i+48
            var stone = prop("terrain_blue",[240,283,201,198],x,y+105,99,Color("68749a"))
            stone.z_index = -5
            if i%2==0:
                var brace = prop(ARCH,[12,527,208,167],x,y+126,141,Color("8592b5"))
                brace.flip_h = i%4==0
                brace.z_index = -3
            if i%4==2 and abs(x)>240:
                for j in 2:
                    var support = prop(ARCH,[31,260,102,230],x,y+226+j*165,80,Color("626d90"))
                    support.z_index = -5
    for side in [-1,1]:
        for j in 7:
            prop("terrain_blue",[31,273,103,215],side*2050,505-j*230,137).flip_h = side<0
        for j in 5:
            var cliff = prop("terrain_blue",[240,283,201,198],side*850,-890-j*168,183,Color("63769b"))
            cliff.z_index = -5
        prop("terrain_blue",[944,935,171,182],side*846,-738,210,Color("677ca8")).z_index = -4
        for j in 5:
            prop("terrain_blue",[996,267,110,227],side*938,-882-j*168,93,Color("6581ab")).flip_h = side>0
    for x in [-1820,-1430,1430,1820]:
        prop(ARCH,[21,695,222,229],x,-384,385,Color("45547a")).z_index = -4
    for side in [-1,1]:
        for i in 7:
            prop("terrain_blue",[944,935,171,182],side*(166+i*93),-824+sin(i)*22,113).z_index = -3
        for i in 3:
            prop(ARCH,[31,260,102,230],side*735,-960-i*176,86)
        for j in 4:
            prop("terrain_blue",[31,273,103,215],side*791,-871-j*160,80).flip_h = side<0
    for x in [-1730,-1350,1330,1710]:
        prop(ARCH,[924,937,163,193],x,-562,80)
    for x in [1180,1860]:
        prop(POST,[1322,22,186,257],x,384,100)
    prop(FOOD,[27,576,254,197],1350,-108,106)
    prop(FOOD,[29,71,246,247],1210,0,112)
    prop(MAGIC,[52,760,152,230],-1870,-474,54)
    prop(MAGIC,[1036,580,216,142],1680,-384,83)
