extends Node2D
## Visual-only preview of the seven sequences; no combat logic.
const CYCLES: Array[StringName] = [&"idle", &"alert", &"walk", &"run", &"attack", &"hit", &"defeat"]
const LABELS = ["Repouso", "Alerta", "Patrulha", "Corrida", "Ataque", "Dano", "Derrota"]
@onready var sprite: AnimatedSprite2D = $Guard
@onready var title: Label = $Title
var selected := 0
var clock := 0.0
var automatic := true

func _ready() -> void:
    _select(0)

func _process(delta: float) -> void:
    if automatic:
        clock += delta
        if clock >= 3.0:
            _select((selected + 1) % CYCLES.size())

func _unhandled_key_input(event: InputEvent) -> void:
    if event is InputEventKey and event.pressed and not event.echo:
        if event.keycode >= KEY_1 and event.keycode <= KEY_7:
            automatic = false
            _select(event.keycode - KEY_1)
        elif event.keycode == KEY_SPACE:
            automatic = true
            _select(0)

func _select(index: int) -> void:
    selected = index
    clock = 0.0
    sprite.stop()
    sprite.play(CYCLES[index])
    title.text = "Guarda drow — " + LABELS[index]

func _draw() -> void:
    draw_rect(Rect2(0, 0, 1280, 720), Color("#202a3c"))
    draw_rect(Rect2(0, 565, 1280, 155), Color("#121a28"))
    draw_line(Vector2(0, 565), Vector2(1280, 565), Color("#68778c"), 2.0)
