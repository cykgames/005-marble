extends LevelDef
## Generated (Glassworks 18/48, tier 1): turntable, ice_lane, slalom, bounce_gap.


func _init() -> void:
	id = &"gw_18"
	title = "Prism Turntable"
	hint = "The floor turns under you. Weave between the blocks. Shard and shimmer, mind the seams."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 20.6
	silver_time = 33


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.turntable(2.6, 0.9)
	t.run(4, 1)
	t.ice(12, 2)
	t.checkpoint()
	t.run(3, 1)
	t.slalom(4)
	t.run(4, 1)
	t.tip("Weave between the blocks")
	t.secret_side(1)
	t.run(3, 1)
	t.bounce(2.5)
	t.gap(3)
	t.run(5, 1)
	t.tip("Bounce up, jump the gap")
	t.power(PowerUps.Kind.GRIP)
	t.finish()
	b.scenery(24)
