extends LevelDef
## Generated (Aurora Veil 32/48, tier 2): run, gap_hop, ferry, bounce_up, dark_crumbles.


func _init() -> void:
	id = &"av_32"
	title = "Polar Leap"
	hint = "A clean roll. The platform will not wait. The veil hides the way down."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 29.5
	silver_time = 47.2
	dark = true
	wind = Vector3(2, 0.0, 0.0)


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(10, 3)
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.checkpoint()
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.tip("The pad throws you up")
	t.run(3, 1)
	t.tip("Tiles you can only see in the dark")
	t.crumbles(6, false)
	t.run(4, 1)
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(4038)
