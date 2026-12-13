extends LevelDef
## Generated (Verdant Deep 30/36, tier 2): drop_run, belt_ride, crumble_cross, mud_pit, slalom.


func _init() -> void:
	id = &"vd_30"
	title = "Canopy Descent"
	hint = "Roll off the edges. The tiles will not hold. Root and vine, do not stumble."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 31
	silver_time = 49.6


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.run(3, 1)
	t.belt(12, false, 6)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.tip("The tiles will not hold")
	t.run(3, 1)
	t.mud(8)
	t.run(4, 1)
	t.tip("The tar slows you down")
	t.run(3, 1)
	t.slalom(5)
	t.run(4, 1)
	t.tip("Weave between the blocks")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(1036)
