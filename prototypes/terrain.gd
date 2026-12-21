extends Node2D
const FLOOR_Y = 568.0
const ROOM_WIDTH = 1900.0
func _ready() -> void:
    _solid(Vector2(ROOM_WIDTH/2, FLOOR_Y+75), Vector2(ROOM_WIDTH, 150))
    _solid(Vector2(25, 360), Vector2(110, 720))
    _solid(Vector2(ROOM_WIDTH-25, 360), Vector2(110, 720))

func _solid(center: Vector2, size: Vector2) -> void:
    var body := StaticBody2D.new()
    body.position = center
    var shape := RectangleShape2D.new()
    shape.size = size
    var collider := CollisionShape2D.new()
    collider.shape = shape
    body.add_child(collider)
    add_child(body)
