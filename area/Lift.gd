extends AnimatableBody2D

var moving := false
var arrived := false
@onready var lever: Sprite2D = $Alavanca
@onready var cabin: Sprite2D = $Cabine
@export var destination_y := -1740.0

func start():
    moving = true
    lever.flip_h = true
    cabin.texture.region = Rect2(44,4,278,373)
    cabin.scale = Vector2.ONE*185/278
    cabin.position.y = -114

func _physics_process(dt):
    if moving:
        position.y = move_toward(position.y,destination_y,265*dt)
        if is_equal_approx(position.y,destination_y):
            arrived = true
            moving = false

@export var discovery_size := Vector2(600,450)
@export var interaction_size := Vector2(176,36)

func near(point: Vector2) -> bool:
    return Rect2(-discovery_size/2,discovery_size).has_point(to_local(point))

func can_board(point: Vector2) -> bool:
    return Rect2(-interaction_size/2,interaction_size).has_point(to_local(point))
