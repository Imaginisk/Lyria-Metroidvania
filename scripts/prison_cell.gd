extends Node2D
const Progress = preload("res://components/progress.gd")
const Drow = preload("res://area/Guard.gd")

@onready var hero = $Personagens/Lyria
@onready var lift = $Elevador
@onready var hud = $Interface
@onready var camera: Camera2D = $Personagens/Lyria/Camera2D
@onready var key: Area2D = $Chave
var keeper
var protectors: Array = []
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
            if guard.protects_key:
                keeper = guard
                protectors.append(guard)
            guard.hero = hero
            hero.strike.connect(guard.receive)
            guard.impact.connect(impact.bind(guard))
    shadow = air.halo(self,Vector2.ZERO,Vector2(0.76,0.12),Color(0,0,0.07,0.83))
    var bob = create_tween().set_loops()
    bob.tween_property(key.get_node("Arte"),"position:y",-10,0.85)
    bob.tween_property(key.get_node("Arte"),"position:y",0,0.85)
    $Saida.global_position.x = lift.global_position.x
    lift.destination_y = $Saida.global_position.y
    if get_tree().get_meta("lyria_resume",false):
        get_tree().remove_meta("lyria_resume")
        var stage := Progress.read_stage()
        if stage>0:
            visited = true
            checkpoint = lift.position + Vector2(0,-3)
            hero.position = checkpoint
            has_key = stage>=2
            inserted = stage>=3
            if has_key:
                key.hide()
                for guard in protectors:
                    guard.queue_free()
            lift.lever.flip_h = inserted
            camera.reset_smoothing()
    else:
        tell("A voz  •  Procure o poço do elevador.",4)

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

func current_zone():
    for zone in $Zonas.get_children():
        if zone.contains(hero.global_position):
            return zone
    return null

func _physics_process(dt):
    var use := Input.is_action_just_pressed("use")
    remaining -= dt
    if hero.hp<=0 or hero.position.y>fall_limit:
        hero.position = checkpoint
        hero.velocity = Vector2.ZERO
        hero.vitals.restore()
        hero.immune = 2
        hero.action = ""
        hero.climbing = false
        camera.reset_smoothing()
        tell("A voz  •  Levante-se, Lyria.")
    var point = hero.global_position
    var zone = current_zone()
    var near_lift = lift.near(point)
    if not visited and near_lift:
        visited = true
        checkpoint = lift.position + Vector2(0,-3)
        Progress.write_stage(2 if has_key else 1)
        tell("Elevador desativado  •  Procure a chave no armazém." if not has_key else "Elevador encontrado")
    var hint := ""
    if lift.arrived and $Saida.overlaps_body(hero):
        hint = "Você deixou a prisão drow.   •   Interagir para recomeçar"
        if use:
            Progress.write_stage(0)
            get_tree().change_scene_to_file("res://scenes/opening_cutscene.tscn")
            return
    elif hero.riding:
        hint = "Subindo pelo poço das prisões…"
    elif lift.can_board(point):
        if not has_key:
            hint = "Elevador desativado  •  Chave no armazém, acima à esquerda. Suba saltando."
            if use:
                tell("A voz  •  Os guardas vivem à direita. O carcereiro guarda o baú à esquerda.")
        elif not inserted:
            hint = "Interagir  •  Inserir chave de ativação"
            if use:
                inserted = true
                Progress.write_stage(3)
                lift.lever.flip_h = true
                remaining = 0
        else:
            hint = "Interagir  •  Subir no elevador"
            if use:
                hero.position = lift.position + Vector2(0,-0.1)
                hero.riding = true
                hero.velocity = Vector2.ZERO
                lift.start()
    elif not has_key and key.overlaps_body(hero):
        var locked := protectors.any(func(g): return is_instance_valid(g) and g.hp>0)
        hint = "Derrote o carcereiro" if locked else "Interagir  •  Pegar chave"
        if use and not locked:
            has_key = true
            Progress.write_stage(2)
            key.hide()
            tell("Chave de ativação obtida  •  Volte ao elevador.")
    elif hero.global_position.distance_to($Prisioneiro.global_position)<270:
        hint = "Interagir  •  Ouvir o prisioneiro"
        if use:
            tell("Prisioneiro  •  O carcereiro ronda o baú a oeste. Espere a espada baixar.")
    elif hero.ladders.any(func(a): return a.contains(point)):
        hint = "↑ ↓   Escada do subsolo"
    elif zone:
        hint = zone.hint
    hud.update_status(hero.hp,hero.mana,"Mecanismo ativo" if inserted else ("Chave de ativação" if has_key else "Encontre a chave" if visited else "Encontre o elevador"))
    var title = zone.title if zone else "Umbraterra"
    hud.zone("Ascensão" if hero.riding else ("Elevador das prisões" if near_lift else title))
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
