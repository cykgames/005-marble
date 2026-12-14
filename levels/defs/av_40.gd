extends LevelDef
## Generated (Aurora Veil 40/48, tier 2): laser_mover, step_climb, veil_glide, sentry_run, bounce_up.


func _init() -> void:
	id = &"av_40"
	title = "Nimbus Steps"
	hint = "The lasers wait for no platform. Glide the long way down. Dark, bright, and slightly sideways."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 30.7
	silver_time = 49.1
	dark = true


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.mover(8, 7.0)
	t.lasers(2, 4.5)
	t.run(4, 1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.tip("The veil carries gliders")
	t.glide(6.0, 2.5)
	t.run(8, 2)
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.tip("The sentry shoots on a timer")
	t.secret_side(1)
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.tip("The pad throws you up")
	t.trap(PowerUps.Kind.DIZZY)
	t.power(PowerUps.Kind.FLARE)
	t.finish()
	b.scenery(4046)
