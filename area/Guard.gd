extends CharacterBody2D
const Combat = preload("res://components/combat.gd")
@export var protects_key := false
@export var patrol_range := 240.0

signal impact
var hero
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
var vitals = preload("res://components/vitals.gd").new(3)
var hp: int:
    get: return vitals.health
var state := "idle"
var clock := 0.0
var home := 0.0
var face := -1

func _ready():
    home = position.x
    enter("idle",1.0)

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
    if hp<=0 or absf(diff.y)>76 or diff.x*hero.face < -24 or absf(diff.x)>174 or not Combat.clear_path(self,hero):
        return
    vitals.damage()
    enter("defeat" if hp==0 else "hit",0.27)
    impact.emit()
    if hp==0:
        $Colisao.set_deferred("disabled",true)
        var fade := create_tween()
        fade.tween_interval(0.8)
        fade.tween_property(self,"modulate:a",0,0.45)

func _physics_process(dt):
    if not hero or hp<=0:
        return
    var delta_pos = hero.position-position
    var distance = absf(delta_pos.x)
    var sees = absf(delta_pos.y)<85 and distance<390 and not hero.riding and Combat.clear_path(self,hero)
    velocity.x = 0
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
                velocity.x = face*52
        "run":
            if not sees or absf(position.x-home)>patrol_range and delta_pos.x*(position.x-home)>0:
                enter("idle",0.7)
            elif distance<96:
                enter("attack",0.9)
            else:
                face = 1 if delta_pos.x>0 else -1
                velocity.x = face*176
        "attack":
            if clock<=0.41 and clock+dt>0.41 and distance<125 and delta_pos.x*face>=-16 and absf(delta_pos.y)<67 and sees:
                hero.take_hit(face)
            if clock<=0:
                enter("recover",0.64)
    if velocity.x!=0 and is_on_floor():
        var edge = global_position + Vector2(face*28,-8)
        var floor_ray = PhysicsRayQueryParameters2D.create(edge,edge+Vector2(0,30),1)
        if get_world_2d().direct_space_state.intersect_ray(floor_ray).is_empty():
            velocity.x = 0
            enter("idle",0.45)
    velocity.y = minf(velocity.y+1350*dt,850)
    move_and_slide()
    if is_on_wall() and state in ["walk","run"]:
        enter("idle",0.45)
    anim.flip_h = face<0
