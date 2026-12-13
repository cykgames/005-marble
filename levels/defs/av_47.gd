extends LevelDef
## Generated (Aurora Veil 47/48, tier 2): dark_crumbles, bridge_race, turn_loop, laser_field, zigzag.


func _init() -> void:
	id = &"av_47"
	title = "Star Bridge"
	hint = "The dark hides the tiles. Follow the turns. The veil hides the way down."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 35.6
	silver_time = 57
	dark = true
	wind = Vector3(-2, 0.0, 0.0)


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.tip("Tiles you can only see in the dark")
	t.crumbles(6, false)
	t.run(4, 1)
	t.run(3, 1)
	t.bridge(10, 4.5, 2)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.run(3, 1)
	t.lasers(3, 4)
	t.run(4, 1)
	t.tip("Wait for the dark")
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(4053)
