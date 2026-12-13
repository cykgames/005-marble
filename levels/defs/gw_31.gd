extends LevelDef
## Generated (Glassworks 31/36, tier 2): gap_hop, step_climb, beam_narrow, bumper_alley, bridge_build.


func _init() -> void:
	id = &"gw_31"
	title = "Mirror Leap"
	hint = "Mind the gaps. Stay on the beam. Glass underfoot, nothing wasted."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 25.3
	silver_time = 40.5


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.beam(10, 2)
	t.run(3, 1)
	t.tip("Stay on the beam")
	t.run(3, 1)
	t.bumpers(5)
	t.run(4, 1)
	t.tip("The bumpers scatter you")
	t.run(3, 1)
	t.bridge(12, 0.0, 2)
	t.run(4, 1)
	t.tip("The button builds the bridge")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(37)
