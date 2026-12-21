extends SceneTree

var room
var hero
var valid := true

func check(ok):
    if not ok:
        valid = false
        push_error("Falha no percurso em "+str(hero.position))

func _initialize():
    Engine.set_meta("lyria_test",true)
    run.call_deferred()

func tick(n):
    for i in n:
        await physics_frame

func tap(a):
    Input.action_press(a)
    await tick(2)
    Input.action_release(a)
    await tick(2)

func walk(target):
    var dir = signf(target-hero.position.x)
    var a = "west" if dir<0 else "east"
    Input.action_press(a)
    for i in 900:
        if (target-hero.position.x)*dir<=7:
            break
        await physics_frame
    Input.action_release(a)
    await tick(12)
    print(target," ",hero.position," hp ",hero.hp)

func run():
    change_scene_to_file("res://scenes/opening_cutscene.tscn")
    await tick(5)
    for i in 5:
        current_scene.advance()
        await tick(5)
    await tick(80)
    room = current_scene
    hero = room.hero
    await walk(0)
    await tick(100)
    print("lift ",hero.position,room.visited)
    await tap("use")
    check(room.visited and not room.lift.moving and not room.inserted)
    await walk(740)
    for x in [845,945,1045,1190]:
        await tap("jump")
        await walk(x)
        await tick(30)
    Input.action_press("whip")
    await tick(220)
    Input.action_release("whip")
    check(hero.position.y < -380)
    await walk(1620)
    await walk(740)
    await tick(55)
    await walk(1632)
    Input.action_press("duck")
    await tick(110)
    Input.action_release("duck")
    check(hero.position.y > 380)
    print("lower ",hero.position)
    Input.action_press("up")
    await tick(110)
    Input.action_release("up")
    check(absf(hero.position.y)<1)
    print("kitchen ",hero.position)
    await walk(-495)
    Input.action_press("whip")
    await tick(160)
    Input.action_release("whip")
    await walk(-735)
    for x in [-845,-945,-1045,-1190]:
        await tap("jump")
        await walk(x)
        await tick(30)
    await walk(-1250)
    Input.action_press("whip")
    await tick(200)
    Input.action_release("whip")
    check(room.keeper.hp==0)
    print("keeper ",room.keeper.hp)
    await walk(-1500)
    await tap("use")
    check(room.has_key)
    print("key ",room.has_key)
    if "--death" in OS.get_cmdline_user_args():
        for i in hero.hp:
            hero.immune = 0
            hero.take_hit(1)
            await tick(6)
        check(room.has_key and hero.hp==5 and absf(hero.position.x)<10)
    await walk(0)
    await tick(70)
    await tap("use")
    await tap("use")
    await tick(470)
    check(room.inserted and absf(hero.position.y-room.lift.position.y)<1)
    check(room.get_node("Saida").overlaps_body(hero))
    print("exit ",room.lift.arrived," ",room.lift.position,hero.position)
    quit(0 if valid and room.lift.arrived and hero.position.y< -1700 else 1)
