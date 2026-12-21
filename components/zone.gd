@tool
extends Marker2D

@export var size := Vector2(300,200):
    set(value):
        size = value
        queue_redraw()
@export var title := ""
@export var hint := ""

func contains(point: Vector2) -> bool:
    return Rect2(-size/2,size).has_point(to_local(point))

func _draw():
    if Engine.is_editor_hint():
        draw_rect(Rect2(-size/2,size),Color(0.6,0.85,1,0.45),false,2)
