extends LevelDef
## Generated (Aurora Veil 20/48, tier 2): veil_glide, step_climb, laser_mover, gap_hop, run.


func _init() -> void:
	id = &"av_20"
	title = "Polar Glide"
	hint = "Glide the long way down. The lasers wait for no platform. The veil hides the way down."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 32.2
	silver_time = 51.5
	dark = true
	wind = Vector3(2, 0.0, 0.0)


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.tip("The veil carries gliders")
	t.glide(6.0, 2.5)
	t.run(8, 2)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.secret_side(1)
	t.checkpoint()
	t.run(3, 1)
	t.mover(8, 7.0)
	t.lasers(2, 4.5)
	t.run(4, 1)
	t.tip("The lasers wait for no platform")
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Mind the gaps")
	t.run(10, 2)
	t.tip("A clean roll")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(4026)
