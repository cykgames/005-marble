extends LevelDef
## Generated (Ember Foundry 24/36, tier 2): beam_narrow, step_climb, turn_loop, belt_fight, zigzag.


func _init() -> void:
	id = &"ef_24"
	title = "Coal Beam"
	hint = "Stay on the beam. Follow the turns. Slag underfoot, the forge waits."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 27.8
	silver_time = 44.5
	gravity_scale = 1.2


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.beam(14, 1)
	t.run(3, 1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.run(3, 1)
	t.belt(12, true, 6)
	t.run(4, 1)
	t.tip("Roll back against the belt")
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(2030)
