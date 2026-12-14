extends LevelDef
## Generated (Tidal Reef 24/48, tier 2): bridge_build, bounce_up, belt_ride, bounce_gap, fan_lift.


func _init() -> void:
	id = &"tr_24"
	title = "Kelp Bounce"
	hint = "The button builds the bridge. The belt carries you. The reef wakes with the tide."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 20.5
	silver_time = 32.8


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bridge(14, 0.0, 2)
	t.run(4, 1)
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.belt(10, false, 6)
	t.run(4, 1)
	t.tip("The belt carries you")
	t.run(3, 1)
	t.bounce(3)
	t.gap(3.5)
	t.run(5, 1)
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.tip("Ride the updraft")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(3030)
