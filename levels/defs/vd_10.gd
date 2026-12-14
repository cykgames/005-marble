extends LevelDef
## Generated (Verdant Deep 10/48, tier 1): slalom, belt_ride, patrol_run, gap_hop.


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
	t.gap(3)
	t.run(5, 1)
	t.tip("Mind the gaps")
	t.secret_side(-1)
	t.finish()
	b.scenery(1016)
