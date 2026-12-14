extends LevelDef
## Generated (Verdant Deep 4/48, tier 1): bounce_up, crumble_cross, patrol_run, arena.


func _init() -> void:
	id = &"vd_04"
	title = "Fern Bounce"
	hint = "The pad throws you up. Dodge the patrol. The undergrowth fights back."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 24
	silver_time = 38.4


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bounce(2.5)
	t.run(4, 1)
	t.run(3, 1)
	t.crumbles(4)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.patrol(3.0, 3.2)
	t.run(4, 1)
	t.tip("Dodge the patrol")
	t.secret_side(-1)
	t.run(3, 1)
	t.arena(14.0, 6, 1)
	t.run(4, 1)
	t.tip("Clear the ring")
	t.power(PowerUps.Kind.SHIELD)
	t.finish()
	b.scenery(1010)
