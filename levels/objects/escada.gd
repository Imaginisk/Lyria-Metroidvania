@tool
extends Node2D

const SHEET = preload("res://assets/atlas/drow_prison.png")
@export_range(48,2000,1) var length := 384.0:
    set(value):
        length = value
        queue_redraw()
@export_range(10,120,1) var reach := 48.0

func contains(point: Vector2) -> bool:
    var d := point-global_position
    return absf(d.x)<=reach and d.y>=-1 and d.y<=length+1

func _draw():
    var steps := maxi(1,roundi(length/96))
    var h := length/steps
    for i in steps:
        draw_texture_rect_region(SHEET,Rect2(-46,i*h-20,92,h+21),Rect2(980,796,123,157))
