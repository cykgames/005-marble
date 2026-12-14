extends LevelDef
## Generated (Aurora Veil 21/48, tier 2): gap_hop, beam_narrow, sentry_run, patrol_run, bridge_race.


func _init() -> void:
	id = &"av_21"
	title = "Comet Watch"
	hint = "Mind the gaps. The sentry shoots on a timer. Northern lights, unreliable footing."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 26.1
	silver_time = 41.8
	dark = true


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.run(3, 1)
	t.beam(12, 1)
	t.run(3, 1)
	t.checkpoint()
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.tip("The sentry shoots on a timer")
	t.run(4, 1)
	t.patrol(3.0, 2.8)
	t.run(4, 1)
	t.run(3, 1)
	t.bridge(12, 4.5, 2)
	t.run(4, 1)
	t.tip("Beat the bridge timer")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(4027)
