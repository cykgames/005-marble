extends LevelDef
## Generated (Glassworks 17/36, tier 1): crumble_cross, fan_bridge, ferry, zigzag.


func _init() -> void:
	id = &"gw_17"
	title = "Vapor Crumble"
	hint = "The tiles will not hold. The platform will not wait. Every pane remembers a footprint."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 34.4
	silver_time = 55


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.crumbles(4)
	t.run(4, 1)
	t.run(3, 1)
	t.fan(3)
	t.bridge(10, 5, 2)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.mover(8, 7)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.run(4, 1)
	t.gap(2.5)
	t.run(3, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.gap(2.5)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.finish()
	b.scenery(23)
