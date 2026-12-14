extends LevelDef
## Generated (Glassworks 30/48, tier 2): crumble_cross, bounce_up, zigzag, fan_lift, beam_narrow.


func _init() -> void:
	id = &"gw_30"
	title = "Prism Crumble"
	hint = "The tiles will not hold. Zigzag onward. Shard and shimmer, mind the seams."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 24
	silver_time = 38.4


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.secret_behind()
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
	t.fan(4)
	t.run(4, 1)
	t.tip("Ride the updraft")
	t.run(3, 1)
	t.beam(12, 1)
	t.run(3, 1)
	t.tip("Stay on the beam")
	t.trap(PowerUps.Kind.DIZZY)
	t.power(PowerUps.Kind.GRIP)
	t.finish()
	b.scenery(36)
