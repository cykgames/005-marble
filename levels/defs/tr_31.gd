extends LevelDef
## Generated (Tidal Reef 31/36, tier 2): bounce_up, belt_ride, run, drop_run, bridge_build.


func _init() -> void:
	id = &"tr_31"
	title = "Tide Belt"
	hint = "The pad throws you up. A clean roll. Low water, long jumps."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 21.4
	silver_time = 34.2
	gravity_scale = 0.75


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.run(3, 1)
	t.belt(10, false, 6)
	t.run(4, 1)
	t.checkpoint()
	t.run(10, 3)
	t.tip("A clean roll")
	t.secret_guard(3.0, 3.6)
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.tip("Roll off the edges")
	t.run(3, 1)
	t.bridge(14, 0.0, 2)
	t.run(4, 1)
	t.tip("The button builds the bridge")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(3037)
