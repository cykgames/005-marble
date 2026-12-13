extends LevelDef
## Generated (Aurora Veil 37/48, tier 2): gap_hop, veil_glide, beam_narrow, ferry, patrol_run.


func _init() -> void:
	id = &"av_37"
	title = "Star Leap"
	hint = "Mind the gaps. Stay on the beam. Dark, bright, and slightly sideways."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 29.3
	silver_time = 46.9
	dark = true


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.run(4, 1)
	t.tip("The veil carries gliders")
	t.glide(6.0, 2.5)
	t.run(8, 2)
	t.checkpoint()
	t.run(3, 1)
	t.beam(14, 1)
	t.run(3, 1)
	t.tip("Stay on the beam")
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.run(4, 1)
	t.patrol(3.0, 2.8)
	t.run(4, 1)
	t.tip("Dodge the patrol")
	t.trap(PowerUps.Kind.DIZZY)
	t.power(PowerUps.Kind.FLARE)
	t.finish()
	b.scenery(4043)
