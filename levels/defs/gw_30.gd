extends LevelDef
## Generated (Glassworks 30/36, tier 2): crumble_cross, bounce_up, zigzag, laser_field, slalom.


func _init() -> void:
	id = &"gw_30"
	title = "Prism Crumble"
	hint = "The tiles will not hold. Zigzag onward. Shard and shimmer, mind the seams."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 32
	silver_time = 51.2


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.run(3, 1)
	t.lasers(3, 4)
	t.run(4, 1)
	t.tip("Wait for the dark")
	t.run(3, 1)
	t.slalom(5)
	t.run(4, 1)
	t.tip("Weave between the blocks")
	t.trap(PowerUps.Kind.DIZZY)
	t.power(PowerUps.Kind.GRIP)
	t.finish()
	b.scenery(36)
