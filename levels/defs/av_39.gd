extends LevelDef
## Generated (Aurora Veil 39/48, tier 2): zigzag, bounce_up, laser_field, run, patrol_run.


func _init() -> void:
	id = &"av_39"
	title = "Comet Zigzag"
	hint = "Zigzag onward. Wait for the dark. Northern lights, unreliable footing."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 23.4
	silver_time = 37.4
	dark = true


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.lasers(3, 4)
	t.run(4, 1)
	t.tip("Wait for the dark")
	t.run(8, 3)
	t.tip("A clean roll")
	t.run(4, 1)
	t.patrol(3.0, 2.8)
	t.run(4, 1)
	t.tip("Dodge the patrol")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(4045)
