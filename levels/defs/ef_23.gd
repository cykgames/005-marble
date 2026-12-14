extends LevelDef
## Generated (Ember Foundry 23/48, tier 2): crumble_cross, step_climb, ferry, belt_fight, slalom.


func _init() -> void:
	id = &"ef_23"
	title = "Iron Crumble"
	hint = "The tiles will not hold. The platform will not wait. Heat and hurry, keep rolling."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 38.6
	silver_time = 61.8


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.run(3, 1)
	t.belt(12, true, 6)
	t.run(4, 1)
	t.tip("Roll back against the belt")
	t.run(3, 1)
	t.slalom(5)
	t.run(4, 1)
	t.tip("Weave between the blocks")
	t.secret_guard(3.0, 3.6)
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(2029)
