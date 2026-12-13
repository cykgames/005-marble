extends LevelDef
## Generated (Glassworks 18/36, tier 1): ice_lane, slalom, bounce_gap, fan_lift.


func _init() -> void:
	id = &"gw_18"
	title = "Prism Ice"
	hint = "Ice keeps your speed. Bounce up, jump the gap. Shard and shimmer, mind the seams."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 19.2
	silver_time = 30.7


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.ice(12, 1)
	t.run(3, 1)
	t.slalom(4)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.bounce(2.5)
	t.gap(3)
	t.run(5, 1)
	t.tip("Bounce up, jump the gap")
	t.run(3, 1)
	t.fan(3)
	t.run(4, 1)
	t.tip("Ride the updraft")
	t.power(PowerUps.Kind.GRIP)
	t.finish()
	b.scenery(24)
