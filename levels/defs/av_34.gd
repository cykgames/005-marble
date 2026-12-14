extends LevelDef
## Generated (Aurora Veil 34/48, tier 2): gap_hop, ferry, run, turntable, step_climb.


func _init() -> void:
	id = &"av_34"
	title = "Nimbus Leap"
	hint = "Mind the gaps. A clean roll. Dark, bright, and slightly sideways."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 27
	silver_time = 43.2
	dark = true


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.secret_behind()
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.checkpoint()
	t.run(8, 3)
	t.tip("A clean roll")
	t.run(3, 1)
	t.turntable(2.8, 1.1)
	t.run(4, 1)
	t.tip("The floor turns under you")
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.trap(PowerUps.Kind.DIZZY)
	t.power(PowerUps.Kind.FLARE)
	t.finish()
	b.scenery(4040)
