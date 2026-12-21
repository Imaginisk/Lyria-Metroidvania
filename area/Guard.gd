extends Node2D

signal impact
var hero
var anim := AnimatedSprite2D.new()
var hp := 3
var state := "idle"
var clock := 0.0
var home := 0.0
var face := -1

func _ready():
    home = position.x
    anim.sprite_frames = preload("res://assets/enemies/drow_guard/drow_guard_frames.tres")
    anim.scale = Vector2.ONE*0.34
    add_child(anim)
    enter("idle",1.0)
    if hero:
        hero.strike.connect(receive)

func enter(next,duration):
    state = next
    anim.position.y = -float({"idle":75,"alert":75,"walk":72,"hit":69,"defeat":69}.get(state,73))
    clock = duration
    anim.modulate = Color.WHITE
    anim.play("idle" if state=="recover" else state)
    if state=="attack":
        anim.modulate = Color("ffb386")
    if state=="hit":
        anim.modulate = Color("ff7584")

func receive():
    var diff = position-hero.position
    if hp<=0 or absf(diff.y)>76 or diff.x*hero.face < -24 or absf(diff.x)>174:
        return
    hp -= 1
    enter("defeat" if hp==0 else "hit",0.27)
    impact.emit()
    if hp==0:
        var fade := create_tween()
        fade.tween_interval(0.8)
        fade.tween_property(self,"modulate:a",0,0.45)

func _physics_process(dt):
    if not hero or hp<=0:
        return
    var delta_pos = hero.position-position
    var distance = absf(delta_pos.x)
    var sees = absf(delta_pos.y)<85 and distance<390 and not hero.riding
    clock -= dt
    match state:
        "hit","recover","alert":
            if clock<=0:
                enter("run" if sees else "idle",1)
        "idle","walk":
            if sees:
                face = 1 if delta_pos.x>0 else -1
                enter("alert",0.44)
            elif clock<=0:
                if state=="idle":
                    face = -1 if position.x>=home else 1
                    enter("walk",2.0)
                else:
                    enter("idle",1.0)
            elif state=="walk":
                position.x += face*52*dt
        "run":
            if not sees or absf(position.x-home)>240 and delta_pos.x*(position.x-home)>0:
                enter("idle",0.7)
            elif distance<96:
                enter("attack",0.9)
            else:
                face = 1 if delta_pos.x>0 else -1
                position.x += face*176*dt
        "attack":
            if clock<=0.41 and clock+dt>0.41 and distance<125 and delta_pos.x*face>=-16 and absf(delta_pos.y)<67:
                hero.take_hit(face)
            if clock<=0:
                enter("recover",0.64)
    anim.flip_h = face<0
