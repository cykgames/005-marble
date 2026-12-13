extends LevelDef
## Generated (Glassworks 45/48, tier 2): bounce_gap, bumper_alley, ice_turn, ramp_climb, bridge_build.


func _init() -> void:
	id = &"gw_45"
	title = "Prism Bounce"
	hint = "Bounce up, jump the gap. Brake before the corner. Shard and shimmer, mind the seams."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 25.9
	silver_time = 41.4


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bounce(3)
	t.gap(3.5)
	t.run(5, 1)
	t.run(3, 1)
	t.bumpers(5)
	t.run(4, 1)
	t.checkpoint()
	t.ice(8, 1)
	t.turn(Trail.LEFT)
	t.ice(8, 1)
	t.tip("Brake before the corner")
	t.secret_below(-1)
	t.run(3, 1)
	t.ramp(8, 3)
	t.run(4, 1)
	t.tip("Take the slope")
	t.run(3, 1)
	t.bridge(14, 0.0, 2)
	t.run(4, 1)
	t.tip("The button builds the bridge")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(51)
