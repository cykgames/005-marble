extends LevelDef
## Generated (Glassworks 6/48, tier 0): ramp_climb, beam_narrow, fan_bridge.


func _init() -> void:
	id = &"gw_06"
	title = "Prism Ramp"
	hint = "Take the slope. Stay on the beam. Shard and shimmer, mind the seams."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 23.8
	silver_time = 38.1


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
	t.fan(2.5)
	t.bridge(12, 6, 2)
	t.run(4, 1)
	t.tip("Fan up, bridge across")
	t.power(PowerUps.Kind.GRIP)
	t.finish()
	b.scenery(12)
