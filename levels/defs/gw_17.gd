extends LevelDef
## Generated (Glassworks 17/48, tier 1): crumble_cross, turntable, ferry, ramp_climb.


func _init() -> void:
	id = &"gw_17"
	title = "Vapor Crumble"
	hint = "The tiles will not hold. The platform will not wait. Every pane remembers a footprint."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 27.8
	silver_time = 44.5


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.crumbles(4)
	t.run(4, 1)
	t.secret_side(1)
	t.run(3, 1)
	t.turntable(2.6, 0.9)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.mover(8, 7)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.run(3, 1)
	t.ramp(8, 2.5)
	t.run(4, 1)
	t.tip("Take the slope")
	t.finish()
	b.scenery(23)
