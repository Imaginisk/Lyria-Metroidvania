extends SceneTree
## Run after importing. Simulates edits before _ready() on an in-memory instance.
func _initialize():
    run.call_deferred()

func run():
    var map = load("res://levels/umbraterra/umbraterra.tscn").instantiate()
    var floor_layer: TileMapLayer = map.get_node("Terreno/Chao")
    var tile := Vector2i(-5, -10)
    var changed := Vector2i(22, 0)
    floor_layer.erase_cell(tile)
    floor_layer.set_cell(changed, 3, Vector2i.ZERO)
    map.get_node("Personagens/Lyria").position = Vector2(-650,-960)
    map.get_node("Chave").position.x = -1460
    map.get_node("Escadas/Leste").position.x = 1570
    var extra = load("res://area/Guard.tscn").instantiate()
    extra.position = Vector2(1850,0)
    map.get_node("Personagens").add_child(extra)
    root.add_child(map)
    for i in 8:
        await physics_frame
    var ok := floor_layer.get_cell_source_id(tile)==-1 and floor_layer.get_cell_source_id(changed)==3
    ok = ok and map.hero.position.x == -650 and map.key.position.x == -1460
    ok = ok and extra.hero == map.hero and map.hero.ladders[1].position.x == 1570
    var space := root.world_2d.direct_space_state
    for cell in [tile,changed]:
        var at := floor_layer.to_global(floor_layer.map_to_local(cell))
        var hit := space.intersect_ray(PhysicsRayQueryParameters2D.create(at-Vector2(0,70),at+Vector2(0,60)))
        ok = ok and hit.is_empty() == (cell == tile)
    print("Manual level edits: ",ok)
    quit(0 if ok else 1)
