extends LevelDef
## Generated (Tidal Reef 28/36, tier 2): fan_bridge, reef_cannon, mud_pit, bounce_up, drop_run.


func _init() -> void:
	id = &"tr_28"
	title = "Spray Fan"
	hint = "Fan up, bridge across. The tar slows you down. Low water, long jumps."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 31.2
	silver_time = 49.9


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.fan(3.5)
	t.bridge(12, 4.5, 2)
	t.run(4, 1)
	t.run(4, 1)
	t.tip("The cannon throws you far")
	t.cannon(10, 0.0)
	t.run(16, 2)
	t.checkpoint()
	t.run(3, 1)
	t.mud(6)
	t.run(4, 1)
	t.tip("The tar slows you down")
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.tip("The pad throws you up")
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.tip("Roll off the edges")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(3034)
