extends LevelDef
## Generated (Aurora Veil 21/36, tier 2): gap_hop, beam_narrow, crumble_cross, patrol_run, bridge_race.


func _init() -> void:
	id = &"av_21"
	title = "Comet Leap"
	hint = "Mind the gaps. The tiles will not hold. Northern lights, unreliable footing."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 29.9
	silver_time = 47.8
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
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.tip("The tiles will not hold")
	t.run(4, 1)
	t.patrol(3.0, 2.8)
	t.run(4, 1)
	t.tip("Dodge the patrol")
	t.run(3, 1)
	t.bridge(12, 4.5, 2)
	t.run(4, 1)
	t.tip("Beat the bridge timer")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(4027)
