extends RefCounted

const PATH = "user://umbraterra.cfg"

static func read_stage() -> int:
    var data := ConfigFile.new()
    if data.load(PATH)!=OK:
        return 0
    var stage = data.get_value("prison","stage",0)
    return stage if stage is int and stage in [1,2,3] else 0

static func write_stage(stage: int):
    if Engine.has_meta("lyria_test"):
        return
    var data := ConfigFile.new()
    data.set_value("prison","stage",stage)
    if data.save(PATH)!=OK:
        push_warning("Falha ao salvar progresso em "+PATH)
