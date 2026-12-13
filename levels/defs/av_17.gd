extends LevelDef
## Generated (Aurora Veil 17/36, tier 2): patrol_run, crumble_cross, dark_crumbles, laser_mover, beam_narrow.


func _init() -> void:
	id = &"av_17"
	title = "Star Crumble"
	hint = "Dodge the patrol. The dark hides the tiles. The veil hides the way down."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 37.9
	silver_time = 60.6
	dark = true
	wind = Vector3(-2, 0.0, 0.0)


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.patrol(3.0, 2.8)
	t.run(4, 1)
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.tip("Tiles you can only see in the dark")
	t.crumbles(6, false)
	t.run(4, 1)
	t.run(3, 1)
	t.mover(8, 7.0)
	t.lasers(2, 4.5)
	t.run(4, 1)
	t.tip("The lasers wait for no platform")
	t.run(3, 1)
	t.beam(10, 1)
	t.run(3, 1)
	t.tip("Stay on the beam")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(4023)
