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
    var bg := Parallax2D.new()
    bg.scroll_scale = Vector2(0.22,0.13)
    bg.repeat_size = Vector2(2172,724)
    bg.repeat_times = 3
    bg.z_index = -8
    add_child(bg)
    var cave := Sprite2D.new()
    cave.texture = preload("res://assets/backgrounds/underdark_parallax.png")
    cave.modulate = Color("677596")
    bg.add_child(cave)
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
