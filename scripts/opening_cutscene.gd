extends Control

const FRAMES: Array[Texture2D] = [
    preload("res://assets/cutscenes/opening/01_sleeping.png"),
    preload("res://assets/cutscenes/opening/02_no_response.png"),
    preload("res://assets/cutscenes/opening/03_release.png"),
    preload("res://assets/cutscenes/opening/04_head_up.png"),
    preload("res://assets/cutscenes/opening/05_awake.png")
]
const DIALOGUE: Array[String] = [
    "Ei, ei!",
    "Já não dormiu o bastante?",
    "Soltei suas algemas.",
    "Irei abrir a cela.",
    "Você sabe onde me encontrar."
]
const NEXT_SCENE = "res://levels/umbraterra/umbraterra.tscn"
var frame_index := 0
var ending := false
@onready var artwork: TextureRect = $Artwork
@onready var line: Label = $Dialogue/Line
@onready var next_button: Button = $Dialogue/Continue
@onready var fade: ColorRect = $Fade

func _ready() -> void:
    if preload("res://components/progress.gd").read_stage()>0:
        var resume_button := Button.new()
        resume_button.text = "Retomar do elevador"
        resume_button.position = Vector2(28,25)
        resume_button.custom_minimum_size = Vector2(225,54)
        resume_button.pressed.connect(resume_game)
        add_child(resume_button)
    next_button.pressed.connect(advance)
    $Skip.pressed.connect(_finish)
    _show_frame()

func _show_frame() -> void:
    artwork.texture = FRAMES[frame_index]
    line.text = DIALOGUE[frame_index]
    next_button.text = "Iniciar" if frame_index == FRAMES.size() - 1 else "Continuar  ›"

func advance() -> void:
    if ending:
        return
    if frame_index + 1 >= FRAMES.size():
        _finish()
        return
    frame_index += 1
    _show_frame()

func _unhandled_input(event: InputEvent) -> void:
    if event is InputEventJoypadButton and event.pressed and event.button_index == JOY_BUTTON_A:
        advance()
    if event is InputEventKey and event.pressed and not event.echo:
        if event.keycode == KEY_ENTER or event.keycode == KEY_SPACE:
            get_viewport().set_input_as_handled()
            advance()
        elif event.keycode == KEY_ESCAPE:
            get_viewport().set_input_as_handled()
            _finish()

func _finish() -> void:
    if ending:
        return
    ending = true
    next_button.disabled = true
    $Skip.disabled = true
    var tween := create_tween()
    tween.tween_property(fade, "color:a", 1.0, 0.55)
    await tween.finished
    get_tree().change_scene_to_file(NEXT_SCENE)

func resume_game():
    if not ending:
        get_tree().set_meta("lyria_resume",true)
        _finish()
