extends LevelDef
## Generated (Aurora Veil 18/48, tier 2): bounce_up, sentry_run, run, zigzag, patrol_run.


func _init() -> void:
	id = &"av_18"
	title = "Veil Watch"
	hint = "The pad throws you up. A clean roll. Northern lights, unreliable footing."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 18.8
	silver_time = 30.1
	dark = true


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.checkpoint()
	t.run(10, 2)
	t.tip("A clean roll")
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.run(4, 1)
	t.patrol(3.0, 2.8)
	t.run(4, 1)
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(4024)
