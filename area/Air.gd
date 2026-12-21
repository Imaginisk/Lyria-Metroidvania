extends Node2D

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
    for lamp in get_children():
        if lamp is PointLight2D and lamp.name.begins_with("Lanterna"):
            lights.append(lamp)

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
