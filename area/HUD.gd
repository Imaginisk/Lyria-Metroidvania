extends CanvasLayer

var stats := Label.new()
var message := Label.new()
var title := Label.new()

func _ready():
    for l in [stats,message,title]:
        add_child(l)
        l.add_theme_font_size_override("font_size",22)
        l.add_theme_constant_override("outline_size",7)
        l.add_theme_color_override("font_outline_color",Color("091022"))
        l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
        l.size.x = 1280
    stats.position.y = 18
    title.position.y = 23
    title.modulate = Color("94e3ff")
    message.position.y = 622
    stats.size.x = 310
    stats.position.x = 24
    stats.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
    stats.add_theme_font_size_override("font_size",18)
    objective.position = Vector2(908,24)
    objective.size.x = 340
    objective.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
    objective.add_theme_font_size_override("font_size",19)
    objective.add_theme_constant_override("outline_size",6)
    objective.modulate = Color("ffe6aa")
    add_child(objective)
    if DisplayServer.is_touchscreen_available() or OS.has_feature("mobile") or "--touch" in OS.get_cmdline_user_args():
        message.position.y = 540
        var x := 60
        for a in ["west","east","up","duck","dash","use","roll","whip","jump"]:
            var btn := TouchScreenButton.new()
            btn.action = a
            btn.position = Vector2(x,645)
            btn.shape = CircleShape2D.new()
            btn.shape.radius = 51
            btn.passby_press = true
            var label := Label.new()
            label.text = {"west":"◀","east":"▶","up":"↑","duck":"↓","dash":"Correr","use":"Usar","roll":"Rolar","whip":"Atacar","jump":"Pular"}[a]
            label.position = Vector2(-50,-30)
            label.size = Vector2(100,60)
            label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
            label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
            label.add_theme_font_size_override("font_size",21)
            var panel := StyleBoxFlat.new()
            panel.bg_color = Color("13243dcc")
            panel.set_corner_radius_all(24)
            label.add_theme_stylebox_override("normal",panel)
            label.mouse_filter = Control.MOUSE_FILTER_IGNORE
            btn.add_child(label)
            add_child(btn)
            x += 110
            if a=="duck":
                x = 780

func zone(value):
    if title.text!=value:
        title.text = value
        title.modulate.a = 0
        create_tween().tween_property(title,"modulate:a",1,0.35)

var objective := Label.new()

func update_status(hp,mana,goal):
    stats.text = "Vida    "+"◆ ".repeat(hp)+"◇ ".repeat(5-hp)+"\nMana  "+"◆ ".repeat(int(mana))+"◇ ".repeat(2-int(mana))
    objective.text = goal
