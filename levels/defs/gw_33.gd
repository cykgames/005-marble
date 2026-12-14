extends LevelDef
## Generated (Glassworks 33/48, tier 2): ferry, ramp_climb, bridge_build, fan_lift, bounce_up.


func _init() -> void:
	id = &"gw_33"
	title = "Shard Ferry"
	hint = "The platform will not wait. The button builds the bridge. Shard and shimmer, mind the seams."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 26.8
	silver_time = 42.9


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.secret_behind()
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.run(3, 1)
	t.ramp(8, 3)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.bridge(10, 0.0, 2)
	t.run(4, 1)
	t.tip("The button builds the bridge")
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.tip("Ride the updraft")
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.tip("The pad throws you up")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(39)
