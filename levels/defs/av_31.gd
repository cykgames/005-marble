extends LevelDef
## Generated (Aurora Veil 31/48, tier 2): bridge_race, laser_field, turntable, beam_narrow, run.


func _init() -> void:
	id = &"av_31"
	title = "Polar Bridge"
	hint = "Beat the bridge timer. The floor turns under you. Dark, bright, and slightly sideways."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 31.1
	silver_time = 49.8
	dark = true


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bridge(10, 4.5, 2)
	t.run(4, 1)
	t.run(3, 1)
	t.lasers(3, 4)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.turntable(2.8, 1.1)
	t.run(4, 1)
	t.tip("The floor turns under you")
	t.run(3, 1)
	t.beam(12, 1)
	t.run(3, 1)
	t.tip("Stay on the beam")
	t.run(8, 3)
	t.tip("A clean roll")
	t.trap(PowerUps.Kind.SLOW)
	t.power(PowerUps.Kind.FLARE)
	t.finish()
	b.scenery(4037)
