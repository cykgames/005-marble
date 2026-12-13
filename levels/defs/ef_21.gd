extends LevelDef
## Generated (Ember Foundry 21/36, tier 2): step_climb, run, beam_narrow, turn_loop, bridge_race.


func _init() -> void:
	id = &"ef_21"
	title = "Forge Steps"
	hint = "Climb as you go. Stay on the beam. Slag underfoot, the forge waits."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 26.8
	silver_time = 42.9


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.run(10, 1)
	t.checkpoint()
	t.run(3, 1)
	t.beam(12, 1)
	t.run(3, 1)
	t.tip("Stay on the beam")
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.run(3, 1)
	t.bridge(10, 4.5, 2)
	t.run(4, 1)
	t.tip("Beat the bridge timer")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(2027)
