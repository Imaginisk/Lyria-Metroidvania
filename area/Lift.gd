extends AnimatableBody2D

const Art = preload("res://area/Art.gd")
var moving := false
var arrived := false
var lever
var cabin

func _ready():
    var c := CollisionShape2D.new()
    c.shape = RectangleShape2D.new()
    c.shape.size = Vector2(194,20)
    c.position.y = 10
    c.one_way_collision = true
    add_child(c)
    cabin = Art.place(self,"props/elevator",[360,4,304,373],0,8,185)
    cabin.z_index = -1
    Art.place(self,"props/elevator",[1339,292,249,81],0,40,196)
    lever = Art.place(self,"props/elevator",[997,807,290,141],-65,0,68)

func start():
    moving = true
    lever.flip_h = true
    cabin.texture.region = Rect2(44,4,278,373)
    cabin.scale = Vector2.ONE*185/278
    cabin.position.y = -114

func _physics_process(dt):
    if moving:
        position.y = move_toward(position.y,-1740,265*dt)
        if position.y<=-1740:
            arrived = true
            moving = false
