extends LevelDef
## Generated (Aurora Veil 20/36, tier 2): veil_glide, step_climb, zigzag, gap_hop, run.


func _init() -> void:
	id = &"av_20"
	title = "Polar Glide"
	hint = "Glide the long way down. Zigzag onward. The veil hides the way down."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 22.3
	silver_time = 35.7
	dark = true
	wind = Vector3(2, 0.0, 0.0)


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.secret_behind()
	t.run(4, 1)
	t.tip("The veil carries gliders")
	t.glide(6.0, 2.5)
	t.run(8, 2)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Mind the gaps")
	t.run(8, 3)
	t.tip("A clean roll")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(4026)
