extends LevelDef
## Generated (Tidal Reef 25/48, tier 2): mud_pit, belt_ride, gap_hop, bounce_up, ferry_pair.


func _init() -> void:
	id = &"tr_25"
	title = "Tide Tar"
	hint = "The tar slows you down. Mind the gaps. Low water, long jumps."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 38.3
	silver_time = 61.3


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.mud(8)
	t.run(4, 1)
	t.run(3, 1)
	t.belt(12, false, 6)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Mind the gaps")
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.tip("The pad throws you up")
	t.run(3, 1)
	t.mover(8, 7.0)
	t.run(4, 1)
	t.mover(8, 7.0)
	t.run(5, 1)
	t.tip("Two ferries, no hurry")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(3031)
