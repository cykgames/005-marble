extends LevelDef
## Generated (Aurora Veil 48/48, tier 2): patrol_run, turntable, crumble_cross, bounce_up, gap_hop.


func _init() -> void:
	id = &"av_48"
	title = "Veil Turntable"
	hint = "Dodge the patrol. The tiles will not hold. Northern lights, unreliable footing."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 21.8
	silver_time = 34.9
	dark = true


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.patrol(3.0, 2.8)
	t.run(4, 1)
	t.run(3, 1)
	t.turntable(2.8, 1.1)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.tip("The tiles will not hold")
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.tip("The pad throws you up")
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Mind the gaps")
	t.secret_below(1)
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(4054)
