extends LevelDef
## Generated (Aurora Veil 18/36, tier 2): bounce_up, sentry_run, patrol_run, zigzag, laser_mover.


func _init() -> void:
	id = &"av_18"
	title = "Comet Watch"
	hint = "The pad throws you up. Dodge the patrol. Northern lights, unreliable footing."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 30.5
	silver_time = 48.8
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
	t.run(4, 1)
	t.patrol(3.0, 2.8)
	t.run(4, 1)
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.run(3, 1)
	t.mover(8, 7.0)
	t.lasers(2, 4.5)
	t.run(4, 1)
	t.tip("The lasers wait for no platform")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(4024)
