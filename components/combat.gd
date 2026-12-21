extends RefCounted

# World geometry uses bit 1. Bodies, triggers and attacks use separate layers.
static func clear_path(source: Node2D, target: Node2D) -> bool:
    var chest := Vector2(0, -46)
    var ray := PhysicsRayQueryParameters2D.create(source.global_position+chest,target.global_position+chest,1)
    ray.hit_from_inside = true
    return source.get_world_2d().direct_space_state.intersect_ray(ray).is_empty()
