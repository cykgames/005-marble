extends LevelDef
## Generated (Aurora Veil 32/36, tier 2): run, gap_hop, beam_narrow, bounce_up, ferry.


func _init() -> void:
	id = &"av_32"
	title = "Polar Leap"
	hint = "A clean roll. Stay on the beam. The veil hides the way down."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 27.1
	silver_time = 43.4
	dark = true
	wind = Vector3(2, 0.0, 0.0)


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.secret_behind()
	t.run(10, 3)
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.checkpoint()
	t.run(3, 1)
	t.beam(12, 1)
	t.run(3, 1)
	t.tip("Stay on the beam")
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.tip("The pad throws you up")
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(4038)
