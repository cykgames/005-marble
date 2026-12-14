extends LevelDef
## Generated (Aurora Veil 27/48, tier 2): laser_mover, beam_narrow, patrol_run, ferry, run.


func _init() -> void:
	id = &"av_27"
	title = "Comet Lasers"
	hint = "The lasers wait for no platform. Dodge the patrol. Northern lights, unreliable footing."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 37.7
	silver_time = 60.3
	dark = true


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.mover(8, 7.0)
	t.lasers(2, 4.5)
	t.run(4, 1)
	t.run(3, 1)
	t.beam(10, 2)
	t.run(3, 1)
	t.checkpoint()
	t.run(4, 1)
	t.patrol(3.0, 2.8)
	t.run(4, 1)
	t.tip("Dodge the patrol")
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.run(8, 2)
	t.tip("A clean roll")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(4033)
