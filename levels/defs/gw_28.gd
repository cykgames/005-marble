extends LevelDef
## Generated (Glassworks 28/36, tier 2): beam_narrow, fan_bridge, bounce_gap, slalom, fan_lift.


func _init() -> void:
	id = &"gw_28"
	title = "Crystal Fan"
	hint = "Stay on the beam. Bounce up, jump the gap. Glass underfoot, nothing wasted."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 29.9
	silver_time = 47.8


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.beam(12, 2)
	t.run(3, 1)
	t.run(3, 1)
	t.fan(3.5)
	t.bridge(10, 4.5, 2)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.bounce(3)
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Bounce up, jump the gap")
	t.run(3, 1)
	t.slalom(5)
	t.run(4, 1)
	t.tip("Weave between the blocks")
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(34)
