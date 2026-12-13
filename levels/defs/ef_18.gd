extends LevelDef
## Generated (Ember Foundry 18/36, tier 2): slalom, gap_hop, run, step_climb, belt_fight.


func _init() -> void:
	id = &"ef_18"
	title = "Cinder Weave"
	hint = "Weave between the blocks. A clean roll. Slag underfoot, the forge waits."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 28.1
	silver_time = 45


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.slalom(5)
	t.run(4, 1)
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.checkpoint()
	t.run(12, 1)
	t.tip("A clean roll")
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.run(3, 1)
	t.belt(10, true, 6)
	t.run(4, 1)
	t.tip("Roll back against the belt")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(2024)
