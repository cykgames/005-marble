extends LevelDef
## Generated (Aurora Veil 10/48, tier 2): laser_mover, turntable, gap_hop, bounce_up, dark_crumbles.


func _init() -> void:
	id = &"av_10"
	title = "Nimbus Lasers"
	hint = "The lasers wait for no platform. Mind the gaps. Dark, bright, and slightly sideways."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 34.5
	silver_time = 55.2
	dark = true


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.mover(8, 7.0)
	t.lasers(2, 4.5)
	t.run(4, 1)
	t.run(3, 1)
	t.turntable(2.8, 1.1)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Mind the gaps")
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.tip("The pad throws you up")
	t.run(3, 1)
	t.tip("Tiles you can only see in the dark")
	t.crumbles(6, false)
	t.run(4, 1)
	t.trap(PowerUps.Kind.DIZZY)
	t.power(PowerUps.Kind.FLARE)
	t.finish()
	b.scenery(4016)
