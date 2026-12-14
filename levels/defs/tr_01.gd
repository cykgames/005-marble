extends LevelDef
## Generated (Tidal Reef 1/48, tier 1): ferry_pair, jet_run, fan_bridge, bridge_build.


func _init() -> void:
	id = &"tr_01"
	title = "Tide Ferries"
	hint = "Two ferries, no hurry. Fan up, bridge across. Low water, long jumps."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 40.4
	silver_time = 64.6


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.mover(6, 7.0)
	t.run(4, 1)
	t.mover(6, 7.0)
	t.run(5, 1)
	t.run(3, 1)
	t.jet(12, 8.5)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.fan(3)
	t.bridge(10, 5, 2)
	t.run(4, 1)
	t.tip("Fan up, bridge across")
	t.run(3, 1)
	t.bridge(10, 0.0, 2)
	t.run(4, 1)
	t.tip("The button builds the bridge")
	t.finish()
	b.scenery(3007)
