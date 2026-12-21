extends Node2D
const Drow = preload("res://area/Guard.gd")

@onready var hero = $Personagens/Lyria
@onready var lift = $Elevador
@onready var hud = $Interface
@onready var camera: Camera2D = $Personagens/Lyria/Camera2D
@onready var key: Sprite2D = $Chave
@onready var keeper = get_node_or_null("Personagens/Carcereiro")
@onready var air = $Atmosfera
@onready var checkpoint: Vector2 = hero.position
@export var fall_limit := 580.0
var has_key := false
var visited := false
var inserted := false
var note := ""
var remaining := 0.0
var shake := 0.0
var shadow
var freeze := 0.0

func _ready():
    hero.ladders = $Escadas.get_children()
    hero.hurt.connect(impact.bind(hero))
    for guard in $Personagens.get_children():
        if guard is Drow:
            guard.hero = hero
            hero.strike.connect(guard.receive)
            guard.impact.connect(impact.bind(guard))
    shadow = air.halo(self,Vector2.ZERO,Vector2(0.76,0.12),Color(0,0,0.07,0.83))
    var bob = create_tween().set_loops()
    bob.tween_property(key,"position:y",key.position.y-10,0.85)
    bob.tween_property(key,"position:y",key.position.y+0,0.85)
    tell("A voz  •  Siga até o poço central. Desça pela abertura à direita.",5)

func tell(line,seconds=3):
    note = line
    remaining = seconds

func impact(target):
    air.spark(target.position-Vector2(0,55))
    freeze = 0.05
    for actor in $Personagens.get_children():
        if actor==hero or actor.has_signal("impact"):
            actor.set_physics_process(false)
            actor.anim.speed_scale = 0
    shake = 4

func zone(x,y):
    if hero.riding:
        return "Ascensão"
    if y < -700:
        return "Prisão da Umbraterra"
    if y > 210:
        return "Posto de guarda" if x>990 else "Galeria subterrânea"
    if y < -265:
        return "Armazém" if x<0 else "Aposentos drow"
    if absf(x)<230:
        return "Elevador das prisões"
    return "Cozinha" if x>1240 else "Corredor das correntes"

func _physics_process(dt):
    var use := Input.is_action_just_pressed("use")
    remaining -= dt
    if hero.hp<=0 or hero.position.y>fall_limit:
        hero.position = checkpoint
        hero.velocity = Vector2.ZERO
        hero.hp = 5
        hero.immune = 2
        hero.action = ""
        hero.climbing = false
        camera.reset_smoothing()
        tell("A voz  •  Levante-se, Lyria.")
    var x = hero.position.x
    var y = hero.position.y
    var hint := ""
    if lift.arrived:
        hint = "Você deixou a prisão drow.   •   Interagir para recomeçar"
        if use:
            get_tree().change_scene_to_file("res://scenes/opening_cutscene.tscn")
            return
    elif hero.riding:
        hint = "Subindo pelo poço das prisões…"
    elif absf(x-lift.position.x)<88 and absf(y-lift.position.y)<18:
        checkpoint = lift.position + Vector2(0,-3)
        if not visited:
            visited = true
            remaining = 0
        if not has_key:
            hint = "Elevador desativado  •  Chave no armazém, acima à esquerda. Suba saltando."
            if use:
                tell("A voz  •  Os guardas vivem à direita. O carcereiro guarda o baú à esquerda.")
        elif not inserted:
            hint = "Interagir  •  Inserir chave de ativação"
            if use:
                inserted = true
                lift.lever.flip_h = true
                remaining = 0
        else:
            hint = "Interagir  •  Subir no elevador"
            if use:
                hero.position = lift.position + Vector2(0,-0.1)
                hero.riding = true
                hero.velocity = Vector2.ZERO
                lift.start()
    elif absf(x-key.position.x)<115 and absf(y-key.position.y-125)<52 and not has_key:
        hint = "Derrote o carcereiro" if keeper and keeper.hp>0 else "Interagir  •  Pegar chave"
        if use and (not keeper or keeper.hp==0):
            has_key = true
            key.hide()
            tell("Chave de ativação obtida  •  Volte ao centro pela direita.")
    elif hero.global_position.distance_to($Prisioneiro.global_position)<270:
        hint = "Interagir  •  Ouvir o prisioneiro"
        if use:
            tell("Prisioneiro  •  O carcereiro ronda o baú a oeste. Espere a espada baixar.")
    elif hero.ladders.any(func(a): return absf(a.global_position.x-x)<85 and y>=a.global_position.y-20):
        hint = "↑ ↓   Escada do subsolo"
    elif y>220:
        hint = "Escadas nas duas extremidades da galeria"
    elif absf(x)>470 and absf(x)<1050 and y>-350:
        hint = "Salte de degrau em degrau"
    elif y< -800:
        hint = "Siga à direita até a abertura central"
    hud.update_status(hero.hp,hero.mana,"Mecanismo ativo" if inserted else ("Chave de ativação" if has_key else "Encontre a chave" if visited else "Encontre o elevador"))
    hud.zone(zone(x,y))
    hud.message.text = note if remaining>0 else hint

func _process(dt):
    if freeze>0:
        freeze -= dt
        if freeze<=0:
            for actor in $Personagens.get_children():
                if actor==hero or actor.has_signal("impact"):
                    actor.set_physics_process(true)
                    actor.anim.speed_scale = 1
    shake = maxf(0,shake-32*dt)
    var look = clampf(hero.velocity.x*0.27,-82,82)
    camera.position.x = lerpf(camera.position.x,look,1.0-exp(-4.5*dt))
    camera.offset = Vector2(randf_range(-shake,shake),randf_range(-shake,shake))
    shadow.position = hero.position
    shadow.visible = hero.is_on_floor()
