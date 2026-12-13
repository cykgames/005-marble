extends LevelDef
## Generated (Aurora Veil 33/36, tier 2): sentry_run, laser_field, patrol_run, step_climb, fan_lift.


func _init() -> void:
	id = &"av_33"
	title = "Comet Steps"
	hint = "The sentry shoots on a timer. Dodge the patrol. Northern lights, unreliable footing."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 21.6
	silver_time = 34.6
	dark = true


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.run(3, 1)
	t.lasers(3, 4)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.patrol(3.0, 2.8)
	t.run(4, 1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.tip("Ride the updraft")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(4039)
