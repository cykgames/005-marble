extends LevelDef
## Generated (Tidal Reef 31/48, tier 2): bounce_up, belt_ride, fan_bridge, bridge_build, turn_loop.


func _init() -> void:
	id = &"tr_31"
	title = "Tide Belt"
	hint = "The pad throws you up. Fan up, bridge across. Low water, long jumps."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 28.2
	silver_time = 45.1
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
	t.run(3, 1)
	t.fan(3.5)
	t.bridge(12, 4.5, 2)
	t.run(4, 1)
	t.tip("Fan up, bridge across")
	t.run(3, 1)
	t.bridge(14, 0.0, 2)
	t.run(4, 1)
	t.tip("The button builds the bridge")
	t.secret_below(1)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(3037)
