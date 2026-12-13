extends LevelDef
## Generated (Tidal Reef 39/48, tier 2): bounce_up, drop_run, step_climb, run, bridge_build.


func _init() -> void:
	id = &"tr_39"
	title = "Harbor Descent"
	hint = "The pad throws you up. Climb as you go. The reef wakes with the tide."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 20.4
	silver_time = 32.6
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
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.run(12, 2)
	t.tip("A clean roll")
	t.run(3, 1)
	t.bridge(12, 0.0, 2)
	t.run(4, 1)
	t.tip("The button builds the bridge")
	t.secret_below(-1)
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(3045)
