extends LevelDef
## Generated (Ember Foundry 27/36, tier 2): zigzag, belt_crumble, bridge_race, beam_narrow, run.


func _init() -> void:
	id = &"ef_27"
	title = "Forge Zigzag"
	hint = "Zigzag onward. Beat the bridge timer. Slag underfoot, the forge waits."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 32.6
	silver_time = 52.2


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
	t.belt(8, false, 6)
	t.crumbles(4)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.bridge(10, 4.5, 2)
	t.run(4, 1)
	t.tip("Beat the bridge timer")
	t.run(3, 1)
	t.beam(14, 1)
	t.run(3, 1)
	t.tip("Stay on the beam")
	t.run(8, 3)
	t.tip("A clean roll")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(2033)
