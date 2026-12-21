extends RefCounted

var maximum: int
var health: int
var mana := 2.0

func _init(points: int):
    maximum = points
    restore()

func restore():
    health = maximum
    mana = 2.0

func damage():
    health = maxi(0, health-1)

func spend_mana() -> bool:
    if mana < 1:
        return false
    mana -= 1
    return true
