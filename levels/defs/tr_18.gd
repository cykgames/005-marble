extends LevelDef
## Generated (Tidal Reef 18/48, tier 2): jet_run, bounce_up, bridge_build, ice_lane, ferry.


func _init() -> void:
	id = &"tr_18"
	title = "Pearl Current"
	hint = "The current pushes you along. The button builds the bridge. The reef wakes with the tide."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 28.2
	silver_time = 45.1


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.jet(12, 10)
	t.run(4, 1)
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.bridge(10, 0.0, 2)
	t.run(4, 1)
	t.tip("The button builds the bridge")
	t.ice(10, 3)
	t.tip("Ice keeps your speed")
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(3024)
