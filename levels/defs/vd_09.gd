extends LevelDef
## Generated (Verdant Deep 9/48, tier 1): gap_hop, jet_run, run, patrol_run.


func _init() -> void:
	id = &"vd_09"
	title = "Vine Leap"
	hint = "Mind the gaps. A clean roll. Root and vine, do not stumble."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 18.2
	silver_time = 29.1


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.gap(3)
	t.run(5, 1)
	t.run(3, 1)
	t.jet(14, 8.5)
	t.run(4, 1)
	t.checkpoint()
	t.run(10, 3)
	t.tip("A clean roll")
	t.run(4, 1)
	t.patrol(3.0, 3.2)
	t.run(4, 1)
	t.tip("Dodge the patrol")
	t.finish()
	b.scenery(1015)
