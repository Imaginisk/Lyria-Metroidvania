extends Node2D

const Art = preload("res://area/Art.gd")
var lights := []
var clock := 0.0
var glow := GradientTexture2D.new()

func _ready():
    glow.gradient = Gradient.new()
    glow.gradient.colors = PackedColorArray([Color.WHITE,Color(1,1,1,0)])
    glow.fill = GradientTexture2D.FILL_RADIAL
    glow.fill_from = Vector2(0.5,0.5)
    glow.fill_to = Vector2(1,0.5)
    glow.width = 128
    glow.height = 128
    # Only the upper band of the panorama is open cavern.
    var far := plane(-10,0.16,0.065)
    var cave = Art.place(far,"backgrounds/underdark_parallax",[0,0,2172,234],0,810,9500,Color("899abe"))
    cave.position.x = 400
    var ridges := plane(-7,0.47,0.034)
    for i in range(-6,9):
        var x = i*242
        var height = 129+sin(i*4.1)*68
        Art.place(ridges,"terrain_blue",[944,935,171,182],x,height,300,Color("344465"))
        var crag = Art.place(ridges,"terrain_blue",[1160,931,196,185],x,877+cos(i*2)*74,380,Color("36496d"))
        crag.flip_h = i%2==0
    var close := plane(6,1.24,0.014)
    for i in range(-11,13):
        var x = i*312
        var rock = Art.place(close,"terrain_blue",[944,935,171,182],x,72+cos(i*2.3)*52,327,Color("1c233e"))
        rock.flip_h = i%2==0
        Art.place(close,"terrain_blue",[1160,931,196,185],x+110,931+sin(i*4)*44,344,Color("151c32"))
        if i%3==0:
            Art.place(close,"props/elevator",[137,409,80,272],x,147+sin(i)*65,68,Color("313c55"))
    var near := plane(7,1.55,0.009)
    for i in range(-10,12):
        Art.place(near,"terrain_blue",[10,975,209,130],420*i,825+sin(i*5)*22,248,Color("10182e"))
    warm(Vector2(1810,-60),Color("ff9c4a"),2.1)
    warm(Vector2(-1500,-460),Color("ffc078"),0.8)
    warm(Vector2(1410,-490),Color("c285ff"),0.9)
    warm(Vector2(0,-100),Color("5feaff"),1.1)
    var mist := Parallax2D.new()
    mist.scroll_scale = Vector2(0.63,0.5)
    mist.repeat_size = Vector2(1510,800)
    mist.repeat_times = 3
    mist.autoscroll.x = 11
    mist.z_index = -4
    add_child(mist)
    for i in 7:
        halo(mist,Vector2(i*210-700,sin(i*5)*315),Vector2(7,1.2),Color(0.48,0.73,1,0.13))
    for node in get_parent().rooms.get_children():
        if node is Sprite2D and node.texture.region.position.x==1202:
            var light := PointLight2D.new()
            light.texture = glow
            light.color = Color("70bcff")
            light.texture_scale = 3
            light.position = node.position
            add_child(light)
            lights.append(light)
            var flame = particles(node.position,10,0.55,Vector2(4,1))
            flame.color = Color("90faff")
            flame.gravity = Vector2(0,-92)
            flame.scale_amount_max = 0.09
            flame.scale_amount_min = 0.03
    var dust = particles(Vector2(0,-640),930,9,Vector2(2050,1350))
    dust.color = Color(0.8,0.89,1,0.39)
    dust.gravity = Vector2(2,-3)
    dust.preprocess = 9
    dust.scale_amount_min = 0.012
    dust.scale_amount_max = 0.039

func halo(parent,pos,size,tint):
    var s := Sprite2D.new()
    s.texture = glow
    s.position = pos
    s.scale = size
    s.modulate = tint
    parent.add_child(s)
    return s

func particles(pos,count,life,spread):
    var p := CPUParticles2D.new()
    p.texture = glow
    p.position = pos
    p.amount = count
    p.lifetime = life
    p.emission_shape = CPUParticles2D.EMISSION_SHAPE_RECTANGLE
    p.emission_rect_extents = spread
    add_child(p)
    return p

func spark(pos):
    var burst = particles(pos,16,0.24,Vector2(7,9))
    burst.color = Color("ffce94")
    burst.one_shot = true
    burst.explosiveness = 1
    burst.spread = 180
    burst.gravity = Vector2(0,350)
    burst.initial_velocity_min = 80
    burst.initial_velocity_max = 245
    burst.scale_amount_min = 0.04
    burst.scale_amount_max = 0.12
    burst.finished.connect(burst.queue_free)
    burst.restart()

func _process(dt):
    clock += dt
    for l in lights:
        l.energy = 0.65+0.12*sin(clock*9+l.position.x)+0.06*cos(clock*14)


func plane(depth, horizontal, vertical) -> Parallax2D:
    var layer := Parallax2D.new()
    layer.scroll_scale = Vector2(horizontal,vertical)
    layer.z_index = depth
    add_child(layer)
    return layer

func warm(pos,tint,power):
    var lamp := PointLight2D.new()
    lamp.texture = glow
    lamp.color = tint
    lamp.texture_scale = 4
    lamp.energy = power
    lamp.position = pos
    add_child(lamp)
    halo(self,pos,Vector2(2,2),Color(tint,0.14))
