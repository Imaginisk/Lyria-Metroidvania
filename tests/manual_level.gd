extends SceneTree

const MAP = preload("res://levels/umbraterra/umbraterra.tscn")
var valid := true

func _initialize():
    Engine.set_meta("lyria_test", true)
    run.call_deferred()

func tick(count):
    for i in count:
        await physics_frame

func check(ok, label):
    print(label, " ", ok)
    if not ok:
        valid = false

func use():
    Input.action_press("use")
    await tick(3)
    Input.action_release("use")
    await tick(4)

func run():
    var map = MAP.instantiate()
    var guard = map.get_node("Personagens/Carcereiro")
    guard.name = "Chefe"
    map.get_node("Chave").position = Vector2(-1500,-425)
    map.get_node("Escadas/Leste").position.x = 1570
    root.add_child(map)
    var hero = map.hero
    await tick(10)
    Input.action_press("east")
    Input.action_press("dash")
    await tick(195)
    Input.action_release("east")
    Input.action_release("dash")
    await tick(16)
    check(map.visited and map.checkpoint.x==map.lift.position.x,"Descoberta correndo")
    map.remaining = 0
    hero.position = Vector2(1503,-1)
    Input.action_press("duck")
    await tick(15)
    check(not hero.climbing and not map.hud.message.text.contains("↑"),"Fora do alcance")
    hero.position = Vector2(1570,-1)
    await tick(18)
    check(hero.climbing and map.hud.message.text.contains("↑"),"Escada movida")
    Input.action_release("duck")
    var wall := StaticBody2D.new()
    var shape := CollisionShape2D.new()
    shape.shape = RectangleShape2D.new()
    shape.shape.size = Vector2(96,180)
    wall.position = Vector2(-624,-90)
    wall.add_child(shape)
    map.add_child(wall)
    hero.position = Vector2(-555,-1)
    hero.face = -1
    var patrol = map.get_node("Personagens/Patrulha")
    patrol.position = Vector2(-700,0)
    await tick(5)
    Input.action_press("whip")
    await tick(160)
    Input.action_release("whip")
    check(patrol.hp==3 and hero.hp==5 and patrol.position.x < -672,"Parede bloqueia combate")
    hero.position = Vector2(-1500,-385)
    await tick(6)
    await use()
    check(not map.has_key and guard.hp>0,"Guarda renomeado")
    guard.vitals.health = 0
    await use()
    check(map.has_key,"Chave reposicionada")
    quit(0 if valid else 1)
