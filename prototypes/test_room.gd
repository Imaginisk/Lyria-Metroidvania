extends Node2D

const Terrain = preload("res://prototypes/terrain.gd")
const Lyria = preload("res://prototypes/lyria.gd")
var player: CharacterBody2D
var demo := true
var demo_direction := 1.0
var demo_clock := 0.0
var touch_left := false
var touch_right := false
var touch_run := false
var status_label: Label
var demo_button: Button
var run_button: Button

func _ready() -> void:
    var terrain := Terrain.new()
    add_child(terrain)
    player = Lyria.new()
    player.position = Vector2(240, 568)
    add_child(player)
    var camera := Camera2D.new()
    camera.position = Vector2(0,-208)
    camera.position_smoothing_enabled = true
    camera.position_smoothing_speed = 5.0
    camera.limit_left = 0
    camera.limit_top = 0
    camera.limit_right = 1900
    camera.limit_bottom = 720
    player.add_child(camera)
    camera.make_current()
    _setup_ui()

func _physics_process(delta: float) -> void:
    var left := Input.is_physical_key_pressed(KEY_A) or Input.is_physical_key_pressed(KEY_LEFT) or touch_left
    var right := Input.is_physical_key_pressed(KEY_D) or Input.is_physical_key_pressed(KEY_RIGHT) or touch_right
    var shift := Input.is_physical_key_pressed(KEY_SHIFT)
    if left or right or shift:
        _set_demo(false)
    if demo:
        demo_clock += delta
        if player.position.x > 1755:
            demo_direction = -1.0
        elif player.position.x < 145:
            demo_direction = 1.0
        player.move_axis = demo_direction
        player.wants_run = int(demo_clock / 4.0) % 2 == 1
    else:
        player.move_axis = float(int(right) - int(left))
        player.wants_run = shift or touch_run
    status_label.text = player.movement_state

func _set_demo(value: bool) -> void:
    demo = value
    demo_button.text = "Demonstração: ligada" if value else "Demonstração: desligada"
    if value:
        demo_clock = 0.0

func _make_button(text_value: String, size_value: Vector2) -> Button:
    var button := Button.new()
    button.text = text_value
    button.custom_minimum_size = size_value
    button.focus_mode = Control.FOCUS_NONE
    button.add_theme_font_size_override("font_size", 20)
    return button

func _setup_ui() -> void:
    var overlay := CanvasLayer.new()
    add_child(overlay)
    var root := Control.new()
    root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    root.mouse_filter = Control.MOUSE_FILTER_IGNORE
    overlay.add_child(root)
    status_label = Label.new()
    status_label.position = Vector2(18,18)
    status_label.add_theme_font_size_override("font_size", 20)
    root.add_child(status_label)
    demo_button = _make_button("Demonstração: ligada", Vector2(270,48))
    root.add_child(demo_button)
    demo_button.set_anchors_and_offsets_preset(Control.PRESET_TOP_RIGHT)
    demo_button.position -= Vector2(288,-16)
    demo_button.pressed.connect(func(): _set_demo(not demo))
    var controls := HBoxContainer.new()
    root.add_child(controls)
    controls.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_LEFT)
    controls.position += Vector2(18,-80)
    var left := _make_button("←",Vector2(82,62))
    var right := _make_button("→",Vector2(82,62))
    run_button = _make_button("Correr",Vector2(130,62))
    controls.add_child(left)
    controls.add_child(right)
    controls.add_child(run_button)
    left.button_down.connect(func(): touch_left = true; _set_demo(false))
    left.button_up.connect(func(): touch_left = false)
    right.button_down.connect(func(): touch_right = true; _set_demo(false))
    right.button_up.connect(func(): touch_right = false)
    run_button.pressed.connect(func():
        touch_run = not touch_run
        run_button.text = "Correndo" if touch_run else "Correr"
        _set_demo(false)
    )
