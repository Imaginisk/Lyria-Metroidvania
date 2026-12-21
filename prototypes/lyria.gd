extends CharacterBody2D
## Controls only the locomotion prototype. Art is kept as the original sprite sheets.

const WALK = preload("res://assets/lyria_walk.png")
const RUN = preload("res://assets/lyria_run.png")
const CELL = Vector2(443.5, 443.5)
const WALK_SPEED = 145.0
const RUN_SPEED = 295.0

var move_axis: float = 0.0
var wants_run: bool = false
var facing: float = 1.0
var cycle: float = 0.0
var movement_state: String = "Parada"
var sprite: Sprite2D

func _ready() -> void:
    var body_shape := CollisionShape2D.new()
    var rectangle := RectangleShape2D.new()
    rectangle.size = Vector2(40, 92)
    body_shape.shape = rectangle
    body_shape.position.y = -46
    add_child(body_shape)
    sprite = Sprite2D.new()
    sprite.texture = WALK
    sprite.region_enabled = true
    sprite.region_filter_clip_enabled = true
    sprite.scale = Vector2(0.34, 0.34)
    sprite.position = Vector2(0, -CELL.y * 0.34 / 2.0 + 7)
    add_child(sprite)
    _apply_frame()

func _physics_process(delta: float) -> void:
    var target := move_axis * (RUN_SPEED if wants_run else WALK_SPEED)
    velocity.x = move_toward(velocity.x, target, 1400.0 * delta)
    if absf(move_axis) > 0.01:
        facing = signf(move_axis)
    velocity.y = minf(velocity.y + 900.0 * delta, 750.0)
    move_and_slide()
    var next_state := "Parada" if absf(velocity.x) < 7.0 else ("Corrida" if absf(velocity.x) > 205.0 else "Caminhada")
    if next_state != movement_state:
        cycle = 0.0
        movement_state = next_state
    cycle += delta * (10.5 if movement_state == "Corrida" else (6.8 if movement_state == "Caminhada" else 0.0))
    _apply_frame()
    queue_redraw()

func _apply_frame() -> void:
    var index := 2 if movement_state == "Parada" else int(cycle) % 8
    sprite.texture = RUN if movement_state == "Corrida" else WALK
    var origin := Vector2(index % 4, floori(index / 4.0)) * CELL
    sprite.region_rect = Rect2(origin.round(), (origin + CELL).round() - origin.round())
    sprite.flip_h = facing < 0.0

func _draw() -> void:
    var width := 42.0 if movement_state == "Corrida" else 26.0
    draw_set_transform(Vector2(0, 2), 0.0, Vector2(width, 6.0))
    draw_circle(Vector2.ZERO, 1.0, Color(0.02, 0.03, 0.07, 0.46))
