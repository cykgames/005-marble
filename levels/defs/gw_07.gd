extends LevelDef
## Generated (Glassworks 7/48, tier 0): fan_bridge, bumper_alley, zigzag.


func _init() -> void:
	id = &"gw_07"
	title = "Frost Fan"
	hint = "Fan up, bridge across. The bumpers scatter you. Glass underfoot, nothing wasted."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 24
	silver_time = 38.4


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.fan(2.5)
	t.bridge(10, 6, 2)
	t.run(4, 1)
	t.run(3, 1)
	t.bumpers(3)
	t.run(4, 1)
	t.run(4, 1)
	t.gap(2)
	t.run(3, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.gap(2)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.secret_below(-1)
	t.finish()
	b.scenery(13)
