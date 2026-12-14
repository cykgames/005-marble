extends LevelDef
## Generated (Tidal Reef 39/48, tier 2): bounce_up, drop_run, bridge_build, jet_run, ferry.


func _init() -> void:
	id = &"tr_39"
	title = "Harbor Descent"
	hint = "The pad throws you up. The button builds the bridge. The reef wakes with the tide."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 29
	silver_time = 46.4
	gravity_scale = 0.75


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.bridge(14, 0.0, 2)
	t.run(4, 1)
	t.tip("The button builds the bridge")
	t.run(3, 1)
	t.jet(10, 10)
	t.run(4, 1)
	t.tip("The current pushes you along")
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(3045)
