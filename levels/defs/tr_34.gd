extends LevelDef
## Generated (Tidal Reef 34/36, tier 2): bounce_gap, ice_lane, reef_cannon, fan_lift, bridge_build.


func _init() -> void:
	id = &"tr_34"
	title = "Spray Ice"
	hint = "Bounce up, jump the gap. Aim for the far ledge. Low water, long jumps."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 23.7
	silver_time = 37.9


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bounce(3)
	t.gap(3.5)
	t.run(5, 1)
	t.ice(12, 3)
	t.checkpoint()
	t.run(4, 1)
	t.tip("The cannon throws you far")
	t.cannon(10, 0.0)
	t.run(16, 2)
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.tip("Ride the updraft")
	t.run(3, 1)
	t.bridge(12, 0.0, 2)
	t.run(4, 1)
	t.tip("The button builds the bridge")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(3040)
