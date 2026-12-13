extends LevelDef
## Generated (Aurora Veil 9/36, tier 2): ferry, sentry_run, laser_mover, zigzag, laser_field.


func _init() -> void:
	id = &"av_09"
	title = "Comet Lasers"
	hint = "The platform will not wait. The lasers wait for no platform. Northern lights, unreliable footing."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 43.7
	silver_time = 69.9
	dark = true


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.mover(8, 7.0)
	t.lasers(2, 4.5)
	t.run(4, 1)
	t.tip("The lasers wait for no platform")
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.run(3, 1)
	t.lasers(3, 4)
	t.run(4, 1)
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(4015)
