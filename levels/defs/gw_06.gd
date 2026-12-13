extends LevelDef
## Generated (Glassworks 6/36, tier 0): ramp_climb, beam_narrow, bounce_gap.


func _init() -> void:
	id = &"gw_06"
	title = "Prism Ramp"
	hint = "Take the slope. Stay on the beam. Shard and shimmer, mind the seams."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 16.9
	silver_time = 27


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.ramp(8, 2)
	t.run(4, 1)
	t.run(3, 1)
	t.beam(14, 2)
	t.run(3, 1)
	t.run(3, 1)
	t.bounce(2)
	t.gap(2.5)
	t.run(5, 1)
	t.tip("Bounce up, jump the gap")
	t.power(PowerUps.Kind.GRIP)
	t.finish()
	b.scenery(12)
