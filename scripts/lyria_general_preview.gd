extends Node2D
const CYCLES: Array[StringName] = [&"idle", &"walk", &"walk_to_run", &"run", &"run_to_walk", &"jump", &"crouch_transition", &"crouch", &"roll", &"special", &"hammer_locomotion", &"hammer_attack", &"sword_locomotion", &"sword_attack"]
const LABELS = ["Repouso", "Caminhada", "Transição para corrida", "Corrida", "Transição para caminhada", "Pulo", "Transição para agachar", "Agachada", "Rolamento", "Movimento especial", "Movimento com martelo", "Ataque com martelo", "Movimento com espada", "Ataque com espada"]
@onready var sprite: AnimatedSprite2D = $Lyria
@onready var title: Label = $Title
var selected := 0
var elapsed := 0.0
var automatic := true

func _ready() -> void:
    _select(0)

func _process(delta: float) -> void:
    if automatic:
        elapsed += delta
        if elapsed >= 2.5:
            _select((selected + 1) % CYCLES.size())

func _unhandled_key_input(event: InputEvent) -> void:
    if event is InputEventKey and event.pressed and not event.echo:
        if event.keycode == KEY_RIGHT:
            automatic = false
            _select((selected + 1) % CYCLES.size())
        elif event.keycode == KEY_LEFT:
            automatic = false
            _select(posmod(selected - 1, CYCLES.size()))
        elif event.keycode == KEY_SPACE:
            automatic = not automatic
            _select(selected)

func _select(index: int) -> void:
    selected = index
    elapsed = 0.0
    sprite.stop()
    sprite.play(CYCLES[index])
    title.text = "%02d/14   Lyria — %s" % [index + 1, LABELS[index]]

func _draw() -> void:
    draw_rect(Rect2(0, 0, 1280, 720), Color("#202a3c"))
    draw_rect(Rect2(0, 570, 1280, 150), Color("#121a28"))
