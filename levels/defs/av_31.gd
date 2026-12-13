extends LevelDef
## Generated (Aurora Veil 31/36, tier 2): bridge_race, laser_field, gap_hop, bounce_up, veil_glide.


func _init() -> void:
	id = &"av_31"
	title = "Polar Bridge"
	hint = "Beat the bridge timer. Mind the gaps. Dark, bright, and slightly sideways."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 30.5
	silver_time = 48.8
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
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Mind the gaps")
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.tip("The pad throws you up")
	t.run(4, 1)
	t.tip("The veil carries gliders")
	t.glide(6.0, 2.5)
	t.run(8, 2)
	t.trap(PowerUps.Kind.DIZZY)
	t.power(PowerUps.Kind.FLARE)
	t.finish()
	b.scenery(4037)
