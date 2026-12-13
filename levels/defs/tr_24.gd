extends LevelDef
## Generated (Tidal Reef 24/36, tier 2): bridge_build, bounce_up, drop_run, belt_ride, fan_lift.


func _init() -> void:
	id = &"tr_24"
	title = "Pearl Bridge"
	hint = "The button builds the bridge. Roll off the edges. The reef wakes with the tide."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 20.8
	silver_time = 33.3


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
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.tip("Roll off the edges")
	t.run(3, 1)
	t.belt(10, false, 6)
	t.run(4, 1)
	t.tip("The belt carries you")
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.tip("Ride the updraft")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(3030)
