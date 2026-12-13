extends LevelDef
## Generated (Glassworks 1/36, tier 0): zigzag, bumper_alley, bridge_build.


func _init() -> void:
	id = &"gw_01"
	title = "Frost Zigzag"
	hint = "Zigzag onward. The bumpers scatter you. Glass underfoot, nothing wasted."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 19.8
	silver_time = 31.7


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.gap(2)
	t.run(3, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.gap(2)
	t.run(4, 1)
	t.run(3, 1)
	t.bumpers(3)
	t.run(4, 1)
	t.run(3, 1)
	t.bridge(14, 0.0, 2)
	t.run(4, 1)
	t.tip("The button builds the bridge")
	t.finish()
	b.scenery(7)
