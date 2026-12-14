extends LevelDef
## Generated (Tidal Reef 27/48, tier 2): bridge_build, ferry, reef_cannon, bounce_gap, belt_ride.


func _init() -> void:
	id = &"tr_27"
	title = "Kelp Bridge"
	hint = "The button builds the bridge. Aim for the far ledge. The reef wakes with the tide."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 33.3
	silver_time = 53.3
	gravity_scale = 0.75


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bridge(12, 0.0, 2)
	t.run(4, 1)
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.checkpoint()
	t.run(4, 1)
	t.tip("The cannon throws you far")
	t.cannon(10, 0.0)
	t.run(16, 2)
	t.run(3, 1)
	t.bounce(3)
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Bounce up, jump the gap")
	t.run(3, 1)
	t.belt(12, false, 6)
	t.run(4, 1)
	t.tip("The belt carries you")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(3033)
