extends LevelDef
## Generated (Verdant Deep 10/36, tier 1): slalom, belt_ride, patrol_run, drop_run.


func _init() -> void:
	id = &"vd_10"
	title = "Fern Weave"
	hint = "Weave between the blocks. Dodge the patrol. The undergrowth fights back."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 21.2
	silver_time = 33.9


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.slalom(4)
	t.run(4, 1)
	t.run(3, 1)
	t.belt(12, false, 5)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.patrol(3.0, 3.2)
	t.run(4, 1)
	t.tip("Dodge the patrol")
	t.run(4, 1)
	t.drop(1.5)
	t.run(4, 1)
	t.drop(1.5)
	t.run(4, 1)
	t.tip("Roll off the edges")
	t.finish()
	b.scenery(1016)
