extends LevelDef
## Generated (Aurora Veil 37/48, tier 2): gap_hop, turntable, patrol_run, ferry, dark_crumbles.


func _init() -> void:
	id = &"av_37"
	title = "Comet Leap"
	hint = "Mind the gaps. Dodge the patrol. Dark, bright, and slightly sideways."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 30.6
	silver_time = 49
	dark = true


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.run(3, 1)
	t.turntable(2.8, 1.1)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.patrol(3.0, 2.8)
	t.run(4, 1)
	t.tip("Dodge the patrol")
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.run(3, 1)
	t.tip("Tiles you can only see in the dark")
	t.crumbles(6, false)
	t.run(4, 1)
	t.trap(PowerUps.Kind.HEAVY)
	t.power(PowerUps.Kind.FLARE)
	t.finish()
	b.scenery(4043)
