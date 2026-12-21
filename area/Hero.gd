extends CharacterBody2D

signal strike
signal hurt
const Art = preload("res://area/Art.gd")
const INPUTS = {
    "west":[KEY_A,KEY_LEFT,JOY_BUTTON_DPAD_LEFT], "east":[KEY_D,KEY_RIGHT,JOY_BUTTON_DPAD_RIGHT],
    "up":[KEY_W,KEY_UP,JOY_BUTTON_DPAD_UP], "duck":[KEY_S,KEY_DOWN,JOY_BUTTON_DPAD_DOWN],
    "dash":[KEY_SHIFT,JOY_BUTTON_RIGHT_SHOULDER], "jump":[KEY_SPACE,JOY_BUTTON_A],
    "whip":[KEY_J,JOY_BUTTON_X], "roll":[KEY_K,JOY_BUTTON_B], "use":[KEY_E,JOY_BUTTON_Y]}
var anim := AnimatedSprite2D.new()
var shape := CollisionShape2D.new()
var chain := Node2D.new()
var hp := 5
var mana := 2.0
var face := 1
var action := ""
var timer := 0.0
var immune := 0.0
var cooldown := 0.0
var grace := 0.0
var buffer := 0.0
var riding := false
var climbing := false
var running := false
var transition := 0.0

func _ready():
    for a in INPUTS:
        if InputMap.has_action(a):
            continue
        InputMap.add_action(a)
        var keys = INPUTS[a].duplicate()
        var pad := InputEventJoypadButton.new()
        pad.button_index = keys.pop_back()
        InputMap.action_add_event(a,pad)
        for k in keys:
            var key := InputEventKey.new()
            key.physical_keycode = k
            InputMap.action_add_event(a,key)
        if a in ["west","east","up","duck"]:
            var axis := InputEventJoypadMotion.new()
            axis.axis = JOY_AXIS_LEFT_X if a in ["west","east"] else JOY_AXIS_LEFT_Y
            axis.axis_value = -1 if a in ["west","up"] else 1
            InputMap.action_add_event(a,axis)
    shape.shape = RectangleShape2D.new()
    shape.shape.size = Vector2(36,92)
    shape.position.y = -46
    add_child(shape)
    anim.sprite_frames = preload("res://assets/player/lyria_general/lyria_general_frames.tres")
    anim.scale = Vector2.ONE*0.24
    anim.position.y = -56
    add_child(anim)
    add_child(chain)
    for i in 6:
        var link = Art.place(chain,"props/elevator",[133,410,84,275],0,0,9)
        link.rotation = -PI/2
        link.position = Vector2(19+25*i,0)
    chain.hide()

func take_hit(dir):
    if immune>0 or riding or hp<=0:
        return
    hp -= 1
    immune = 1.25
    action = "hurt"
    timer = 0.25
    velocity = Vector2(dir*230,-160)
    hurt.emit()

func _physics_process(dt):
    immune -= dt
    cooldown -= dt
    transition -= dt
    mana = minf(2,mana+dt*0.28)
    var axis := Input.get_axis("west","east")
    var vertical := Input.get_axis("up","duck")
    var ladder := absf(absf(position.x)-1632)<48 and position.y>=-1 and position.y<=385
    if not ladder or axis!=0 or action=="hurt":
        climbing = false
    if ladder and vertical!=0 and axis==0 and action=="":
        climbing = true
    if riding:
        anim.modulate = Color.WHITE
        anim.play("idle")
        chain.hide()
        velocity = Vector2.ZERO
        move_and_slide()
        return
    grace = 0.1 if is_on_floor() else grace-dt
    buffer = 0.13 if Input.is_action_just_pressed("jump") else buffer-dt
    if action=="":
        if axis!=0:
            face = 1 if axis>0 else -1
        if Input.is_action_just_pressed("roll") and mana>=1 and is_on_floor():
            mana -= 1
            timer = 0.42
            immune = maxf(immune,0.39)
            action = "roll"
        elif Input.is_action_pressed("whip") and cooldown<=0:
            action = "attack"
            timer = 0.42
            cooldown = 0.56
    if action!="":
        if action=="attack" and timer>0.24 and timer-dt<=0.24:
            strike.emit()
        timer -= dt
        if timer<=0:
            action = ""
    var low := (vertical>0 and is_on_floor() and not ladder) or action=="roll"
    shape.shape.size.y = 56 if low else 92
    shape.position.y = -shape.shape.size.y/2
    var sprint := Input.is_action_pressed("dash")
    if action=="roll":
        velocity.x = face*420
    elif action!="hurt":
        var speed := 310 if sprint else 150
        velocity.x = move_toward(velocity.x,0 if low or action=="attack" else speed*axis,1600*dt)
    if climbing:
        position.y = clampf(position.y+vertical*230*dt,0,384)
        velocity = Vector2.ZERO
        if position.y in [0.0,384.0]:
            climbing = false
    else:
        if buffer>0 and grace>0 and action=="":
            velocity.y = -595
            buffer = 0
            grace = 0
        velocity.y = minf(850,velocity.y+1350*dt)
        move_and_slide()
    animate(low)

func animate(low):
    anim.flip_h = face<0
    anim.modulate = Color("ff8093") if action=="hurt" else Color(1,1,1,0.65 if immune>0 else 1)
    chain.visible = action=="attack" and timer<0.31 and timer>0.08
    chain.position = Vector2(15*face,-51)
    chain.scale.x = face
    chain.rotation = face*(0.2-timer)*2.8
    var fast := absf(velocity.x)>215
    if fast!=running:
        running = fast
        transition = 0.16
    var state := "idle"
    var rate := 1.0
    if action=="attack":
        state = "special"
        rate = 2.2
    elif action=="hurt":
        state = "crouch_transition"
        rate = 2
    elif action=="roll":
        state = "roll"
        rate = 1.9
    elif climbing:
        state = "walk"
    elif not is_on_floor():
        anim.animation = "jump"
        anim.pause()
        anim.frame = clampi(int((velocity.y+595)/240),0,anim.sprite_frames.get_frame_count("jump")-1)
        return
    elif low:
        state = "crouch"
    elif absf(velocity.x)>12:
        state = "run" if fast else "walk"
        rate = clampf(absf(velocity.x)/(260 if fast else 140),0.6,1.4)
        if transition>0:
            state = "walk_to_run" if fast else "run_to_walk"
            rate = 3.4
    anim.play(state,rate)
